import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/endorsement_tile.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';

class ProfileStateEndorsement extends StatelessWidget {
  final bool? isPrivateView;
  final String? title;

  const ProfileStateEndorsement(
      {super.key, this.isPrivateView = false, this.title});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StatesController>(builder: (statesController) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          if (isPrivateView!)
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Padding(
                  padding: EdgeInsets.only(top: 8.h),
                  child: Text(
                    "${(title?.toLowerCase().contains("endorsed") ?? false) ? (statesController.statisticsData.last.endorsedCount) : (statesController.statisticsData.last.endorsementsCount)} ${title ?? AppTexts.endorsements}",
                    style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                  ),
                ),
              ],
            ),
          WidgetSpacer(
            height: 16.h,
          ),
          Expanded(
            child: ((title?.toLowerCase().contains("endorsed") ?? false)
                    ? statesController.statisticsData.last.endorsedListing ==
                        null
                    : statesController.statisticsData.last.endorsements == null)
                ? const ListViewShimmer(
                    totalItems: 8,
                  )
                : ((title?.toLowerCase().contains("endorsed") ?? false)
                        ? statesController
                            .statisticsData.last.endorsedListing!.isEmpty
                        : statesController
                            .statisticsData.last.endorsements!.isEmpty)
                    ? Align(
                        alignment: Alignment.center,
                        child: NoPoliticianExist(
                          title: "No data found",
                          subTitle:
                              (title?.toLowerCase().contains("endorsed") ??
                                      false)
                                  ? "You didn't endorse to anyone yet"
                                  : "You don't have any endorsements yet",
                        ))
                    : ListView.builder(
                        controller:
                            (title?.toLowerCase().contains("endorsed") ?? false)
                                ? statesController.endorsedScrollController
                                : statesController.endorsementsScrollController,
                        itemCount:
                            (title?.toLowerCase().contains("endorsed") ?? false)
                                ? (statesController.statisticsData.last
                                        .endorsedListing?.length ??
                                    0)
                                : (statesController.statisticsData.last
                                        .endorsements?.length ??
                                    0),
                        shrinkWrap: false,
                        itemBuilder: (context, index) {
                          return Container(
                              width: double.infinity,
                              margin: EdgeInsets.only(bottom: 16.h),
                              child: EndorsementTile(
                                date: statesController.statisticsData.last
                                    .endorsements?[index].createdAt,
                                imagePath: statesController
                                    .statisticsData
                                    .last
                                    .endorsements?[index]
                                    .endorsementable
                                    ?.profileImage,
                                title:
                                    "${statesController.statisticsData.last.endorsements?[index].endorsementable?.firstName ?? ""} ${statesController.statisticsData.last.endorsements?[index].endorsementable?.lastName ?? ""}",
                                comment: statesController.statisticsData.last
                                    .endorsements?[index].endorsementComment,
                              ));
                        },
                      ),
          ),
        ],
      );
    });
  }
}
