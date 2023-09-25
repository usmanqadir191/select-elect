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

class UserProfileStateEndorsed extends StatelessWidget {
  const UserProfileStateEndorsed({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StatesController>(builder: (statesController) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  WidgetSpacer(
                    height: 12.h,
                  ),
                  Text(
                    "${statesController.endorsedListing?.length ?? 0} ${AppTexts.endorsed}",
                    style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  if (statesController.endorsedListing == null)
                    const Expanded(
                      child: ListViewShimmer(
                        totalItems: 10,
                      ),
                    )
                  else if (statesController.endorsedListing == [])
                    const Center(
                      child: NoPoliticianExist(
                        title: "No data found",
                        subTitle: "You didn't endorsed to any page yet",
                      ),
                    )
                  else if (statesController.endorsedListing?.isNotEmpty ??
                      false)
                    Expanded(
                      child: ListView.builder(
                        controller: statesController.endorsedScrollController,
                        itemCount:
                            statesController.endorsedListing?.length ?? 0,
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          return Container(
                              margin: EdgeInsets.symmetric(vertical: 8.h),
                              child: EndorsementTile(
                                imagePath: statesController
                                        .endorsedListing?[index]
                                        .endorsedable
                                        ?.profileImage ??
                                    "",
                                title: statesController.endorsedListing?[index]
                                        .endorsedable?.displayName ??
                                    "@User",
                                comment: statesController
                                    .endorsedListing?[index].endorsementComment,
                                date: statesController
                                    .endorsedListing?[index].createdAt,
                              ));
                        },
                      ),
                    ),
                ],
              ),
            ),
          ],
        ),
      );
    });
  }
}
