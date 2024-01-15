import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';

class ProfileStateLikes extends StatelessWidget {
  const ProfileStateLikes({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StatesController>(builder: (statesController) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            WidgetSpacer(
              height: 8.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "${statesController.statisticsData.last.likers?.length ?? 0} ${AppTexts.likes}",
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 18.h,
            ),
            if (statesController.statisticsData.last.likers == null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 10,
                ),
              )
            else if (statesController.statisticsData.last.likers?.isEmpty ?? true)
              const Expanded(
                child: Center(
                  child: NoDataFound(
                    title: "No data found",
                    subTitle:
                        "You don't have any likes yet, please complete your profile to increase your reach",
                  ),
                ),
              )
            else if (statesController.statisticsData.last.likers?.isNotEmpty ?? false)
              Expanded(
                child: ListView.builder(
                  controller: statesController.likersScrollController,
                  itemCount: statesController.isLoadingMoreData.isTrue
                      ? (statesController.statisticsData.last.likers?.length ?? 0) + 1
                      : (statesController.statisticsData.last.likers?.length ?? 0),
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    if (index == statesController.statisticsData.last.likers?.length) {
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
                        margin: EdgeInsets.only(bottom: 22.h),
                        child: UsersListItemWidget(
                          imagePath: statesController
                              .statisticsData.last.likers?[index].followerable?.profileImage,
                          title:
                              "${statesController.statisticsData.last.likers?[index].followerable?.firstName ?? ""} ${statesController.statisticsData.last.likers?[index].followerable?.lastName ?? ""}",
                          subTitle: statesController
                              .statisticsData.last.likers?[index].followerable?.address,
                          isFollowed: index % 2 == 0 ? false : true,
                          onPressed: () {
                            Get.put(ProfileViewController());
                            Get.find<ProfileViewController>().goToUserDetailsScreen(
                              statesController.statisticsData.last.likers![index].followerable!.id!,
                              isPublicView: statesController
                                          .statisticsData.last.likers![index].followerable!.id! !=
                                      Get.find<UserController>().userModel.value.id
                                  ? true
                                  : false,
                            );
                          },
                        ),
                      );
                    }
                  },
                ),
              ),
          ],
        ),
      );
    });
  }
}
