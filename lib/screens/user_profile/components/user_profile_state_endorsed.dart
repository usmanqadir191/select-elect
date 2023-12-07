import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/endorsement_tile.dart';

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
                  if (statesController.statisticsData.last.endorsedList == null)
                    const Expanded(
                      child: ListViewShimmer(
                        totalItems: 10,
                      ),
                    )
                  else if (statesController
                          .statisticsData.last.endorsedList?.isEmpty ??
                      true)
                    const Expanded(
                      child: Center(
                        child: NoDataFound(
                          title: "No data found",
                          subTitle: "You didn't endorsed to any page yet",
                        ),
                      ),
                    )
                  else if (statesController
                          .statisticsData.last.endorsedList?.isNotEmpty ??
                      false)
                    Expanded(
                      child: ListView.builder(
                        controller: statesController.endorsedScrollController,
                        itemCount: statesController.isLoadingMoreData.isTrue
                            ? (statesController.statisticsData.last.endorsedList
                                        ?.length ??
                                    0) +
                                1
                            : (statesController
                                    .statisticsData.last.endorsedList?.length ??
                                0),
                        physics: const BouncingScrollPhysics(),
                        itemBuilder: (context, index) {
                          if (index ==
                              statesController
                                  .statisticsData.last.endorsedList?.length) {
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
                                          .endorsedList?[index]
                                          .page
                                          ?.profileImage ??
                                      "",
                                  title: statesController.statisticsData.last
                                          .endorsedList?[index].firstName ??
                                      "@User",
                                  comment: "",
                                  date: statesController.statisticsData.last
                                      .endorsedList?[index].updatedAt,
                                  onTap: () {
                                    if (statesController
                                            .statisticsData
                                            .last
                                            .endorsedList?[index]
                                            .page
                                            ?.pageableType ==
                                        PageTypeEnums.Politician.name) {
                                      Get.find<DiscoverSearchController>()
                                          .goToPoliticiansDetailsScreen(
                                              statesController
                                                  .statisticsData
                                                  .last
                                                  .endorsedList![index]
                                                  .page!
                                                  .pageableId!,
                                              statesController
                                                  .statisticsData
                                                  .last
                                                  .endorsedList![index]
                                                  .pageId!);
                                    } else if (statesController
                                            .statisticsData
                                            .last
                                            .endorsedList?[index]
                                            .page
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
