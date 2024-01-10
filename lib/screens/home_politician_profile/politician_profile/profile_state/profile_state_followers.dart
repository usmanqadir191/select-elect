import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/local_data_Controllers/follow_unfollow_data_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';

class ProfileStateFollowers extends StatelessWidget {
  final bool? isFollowers;

  const ProfileStateFollowers({super.key, this.isFollowers = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<StatesController>(builder: (statesController) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: 16.w,
        ),
        child: Column(
          children: [
            WidgetSpacer(
              height: 8.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  "${isFollowers! ? statesController.statisticsData.last.followersCount : statesController.statisticsData.last.followingsCount} ${isFollowers! ? AppTexts.followers : AppTexts.following}",
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 18.h,
            ),
            if (isFollowers!
                ? statesController.statisticsData.last.followers == null
                : statesController.statisticsData.last.followings == null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 8,
                ),
              )
            else if (isFollowers!
                ? statesController.statisticsData.last.followers?.isEmpty ?? true
                : statesController.statisticsData.last.followings?.isEmpty ?? true)
              const Expanded(
                child: Center(
                  child: NoDataFound(
                    title: "No Followers found",
                    subTitle:
                        "You don't have any followers yet, Complete your profile to reach more people",
                  ),
                ),
              ),
            if (isFollowers!
                ? statesController.statisticsData.last.followers?.isNotEmpty ?? false
                : statesController.statisticsData.last.followings?.isNotEmpty ?? false)
              Expanded(
                child: ListView.builder(
                  controller: isFollowers!
                      ? statesController.followersScrollController
                      : statesController.followingsScrollController,
                  itemCount: statesController.isLoadingMoreData.isFalse
                      ? (isFollowers!
                          ? statesController.statisticsData.last.followers?.length ?? 0
                          : statesController.statisticsData.last.followings?.length ?? 0)
                      : (isFollowers!
                              ? statesController.statisticsData.last.followers?.length ?? 0
                              : statesController.statisticsData.last.followings?.length ?? 0) +
                          1,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    if ((isFollowers! &&
                            index == statesController.statisticsData.last.followers?.length) ||
                        (isFollowers == false &&
                            index == statesController.statisticsData.last.followings?.length)) {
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
                        margin: EdgeInsets.only(bottom: 12.h),
                        child: UsersListItemWidget(
                          imagePath: isFollowers!
                              ? (statesController
                                      .statisticsData.last.followers?[index].profileImage ??
                                  "")
                              : statesController.statisticsData.last.followings?[index].page != null
                                  ? (statesController.statisticsData.last.followings?[index].page
                                          ?.profileImage ??
                                      "")
                                  : statesController
                                          .statisticsData.last.followings?[index].profileImage ??
                                      "",
                          title: isFollowers!
                              ? "${statesController.statisticsData.last.followers?[index].firstName ?? "@"} ${statesController.statisticsData.last.followers?[index].lastName ?? ""}"
                              : statesController.statisticsData.last.followings?[index].pageId ==
                                      null
                                  ? "${statesController.statisticsData.last.followings?[index].firstName ?? "@"} ${statesController.statisticsData.last.followings?[index].lastName ?? ""}"
                                  : statesController
                                          .statisticsData.last.followings?[index].firstName ??
                                      "@User",
                          subTitle: isFollowers!
                              ? (statesController.statisticsData.last.followers?[index].address ??
                                  "")
                              : statesController.statisticsData.last.followings?[index].pageId !=
                                          null &&
                                      statesController.statisticsData.last.followings?[index].page
                                              ?.pageableType ==
                                          PageTypeEnums.Business.name
                                  ? AppTexts.business
                                  : (statesController.statisticsData.last.followings?[index].page
                                          ?.pageableType ??
                                      ""),
                          isFollowed: (statesController.statisticsData.last.followings?[index]
                                      .firstName?.isNotEmpty ??
                                  false)
                              ? isFollowers!
                                  ? (statesController
                                          .statisticsData.last.followers![index].isFollowed ??
                                      false)
                                  : true
                              : null,
                          onPressed: (statesController.statisticsData.last.followings?[index]
                                      .firstName?.isNotEmpty ??
                                  false)
                              ? () {
                                  Get.find<FollowUnFollowDataController>().goToDetailsScreens(
                                      isFollowers,
                                      isFollowers!
                                          ? statesController.statisticsData.last.followers![index]
                                          : statesController
                                              .statisticsData.last.followings![index]);
                                }
                              : null,
                          onFollowTap: (statesController.statisticsData.last.followings?[index]
                                      .firstName?.isNotEmpty ??
                                  false)
                              ? isFollowers! &&
                                      statesController.statisticsData.last.followers![index].id !=
                                          Get.find<UserController>().userModel.value.id
                                  ? () {
                                      if (isFollowers!) {
                                        UserGlobal user =
                                            statesController.statisticsData.last.followers![index];
                                        followUnFollowDataController.followUnFollowOnTap(
                                            user, FollowablePlaces.userFollowersListing,
                                            pageType: PageTypeEnums.User, isGeneralSearch: false);
                                      }
                                    }
                                  : null
                              : null,
                          unfollowOnTap: (statesController.statisticsData.last.followings?[index]
                                      .firstName?.isNotEmpty ??
                                  false)
                              ? isFollowers! &&
                                      statesController.statisticsData.last.followers![index].id !=
                                          Get.find<UserController>().userModel.value.id
                                  ? () {
                                      followUnFollowDataController.followUnFollowOnTap(
                                          statesController.statisticsData.last.followers![index],
                                          FollowablePlaces.userFollowersListing,
                                          pageType: PageTypeEnums.User,
                                          isGeneralSearch: false);
                                    }
                                  : (statesController.statisticsData.last.followings?.isNotEmpty ??
                                              false) &&
                                          statesController
                                                  .statisticsData.last.followings![index].id !=
                                              Get.find<UserController>().userModel.value.id
                                      ? () {
                                          {
                                            followUnFollowDataController.followUnFollowOnTap(
                                                statesController
                                                    .statisticsData.last.followings![index],
                                                FollowablePlaces.userFollowersListing,
                                                pageType: PageTypeEnums.User,
                                                isGeneralSearch: false);
                                          }
                                        }
                                      : null
                              : null,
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
