import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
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
                    "${statesController.statisticsData.last.endorsedCount} ${AppTexts.endorsed}",
                    style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  if (statesController.statisticsData.last.endorsedListing ==
                      null)
                    const Expanded(
                      child: ListViewShimmer(
                        totalItems: 10,
                      ),
                    )
                  else if (statesController
                          .statisticsData.last.endorsedListing?.isEmpty ??
                      true)
                    const Expanded(
                      child: Center(
                        child: NoPoliticianExist(
                          title: "No data found",
                          subTitle: "You didn't endorsed to any page yet",
                        ),
                      ),
                    )
                  else if (statesController
                          .statisticsData.last.endorsedListing?.isNotEmpty ??
                      false)
                    Expanded(
                      child: ListView.builder(
                        controller: statesController.endorsedScrollController,
                        itemCount: statesController.isLoadingMoreData.isTrue
                            ? (statesController.statisticsData.last
                                        .endorsedListing?.length ??
                                    0) +
                                1
                            : (statesController.statisticsData.last
                                    .endorsedListing?.length ??
                                0),
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          if (index ==
                              statesController.statisticsData.last
                                  .endorsedListing?.length) {
                            return Padding(
                              padding: EdgeInsets.only(bottom: 40.h),
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                crossAxisAlignment: CrossAxisAlignment.center,
                                children: [
                                  Text(
                                    AppTexts.loading,
                                    style: AppTextStyle.bodySmallRegular,
                                  ),
                                  SizedBox(
                                    width: 10.w,
                                  ),
                                  const CupertinoActivityIndicator(),
                                ],
                              ),
                            );
                          } else {
                            return Container(
                                margin: EdgeInsets.symmetric(vertical: 8.h),
                                child: EndorsementTile(
                                  imagePath: statesController
                                          .statisticsData
                                          .last
                                          .endorsedListing?[index]
                                          .endorsedable
                                          ?.profileImage ??
                                      "",
                                  title: statesController
                                          .statisticsData
                                          .last
                                          .endorsedListing?[index]
                                          .endorsedable
                                          ?.displayName ??
                                      "@User",
                                  comment: statesController
                                      .statisticsData
                                      .last
                                      .endorsedListing?[index]
                                      .endorsementComment,
                                  date: statesController.statisticsData.last
                                      .endorsedListing?[index].createdAt,
                                  onTap: () {
                                    if (statesController
                                            .statisticsData
                                            .last
                                            .endorsedListing?[index]
                                            .endorsedable
                                            ?.pageableType ==
                                        PageTypeEnums.Politician.name) {
                                      Get.find<DiscoverSearchController>()
                                          .goToPoliticiansDetailsScreen(
                                              statesController
                                                  .statisticsData
                                                  .last
                                                  .endorsedListing![index]
                                                  .endorsedable!
                                                  .pageableId!,
                                              statesController
                                                  .statisticsData
                                                  .last
                                                  .endorsedListing![index]
                                                  .endorsedableId!);
                                    } else if (statesController
                                            .statisticsData
                                            .last
                                            .endorsedListing?[index]
                                            .endorsedable
                                            ?.pageableType ==
                                        PageTypeEnums.Political_Party.name
                                            .replaceAll("_", " ")) {
                                    } else {}
                                  },
                                ));
                          }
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
