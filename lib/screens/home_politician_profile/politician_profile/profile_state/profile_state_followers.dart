import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/users_listing_widget.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';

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
                ? statesController.statisticsData.last.followers?.isEmpty ??
                    true
                : statesController.statisticsData.last.followings?.isEmpty ??
                    true)
              const Expanded(
                child: Center(
                  child: NoPoliticianExist(
                    title: "No Followers found",
                    subTitle:
                        "You don't have any followers yet, Complete your profile to reach more people",
                  ),
                ),
              ),
            if (isFollowers!
                ? statesController.statisticsData.last.followers?.isNotEmpty ??
                    false
                : statesController.statisticsData.last.followings?.isNotEmpty ??
                    false)
              Expanded(
                child: ListView.builder(
                  controller: isFollowers!
                      ? statesController.followersScrollController
                      : statesController.followingsScrollController,
                  itemCount:
                      statesController.isLoadingMoreData.isFalse
                          ? (isFollowers!
                              ? statesController
                                      .statisticsData.last.followers?.length ??
                                  0
                              : statesController
                                      .statisticsData.last.followings?.length ??
                                  0)
                          : (isFollowers!
                                  ? statesController.statisticsData.last
                                          .followers?.length ??
                                      0
                                  : statesController.statisticsData.last
                                          .followings?.length ??
                                      0) +
                              1,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    if ((isFollowers! &&
                            index ==
                                statesController
                                    .statisticsData.last.followers?.length) ||
                        (isFollowers == false &&
                            index ==
                                statesController
                                    .statisticsData.last.followings?.length)) {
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
                              ? (statesController.statisticsData.last
                                      .followers?[index].profileImage ??
                                  "")
                              : statesController.statisticsData.last
                                          .followings?[index].followableUser !=
                                      null
                                  ? (statesController
                                          .statisticsData
                                          .last
                                          .followings?[index]
                                          .followableUser
                                          ?.profileImage ??
                                      "")
                                  : (statesController
                                          .statisticsData
                                          .last
                                          .followings?[index]
                                          .followablePage
                                          ?.profileImage ??
                                      ""),
                          title: isFollowers!
                              ? "${statesController.statisticsData.last.followers?[index].firstName ?? ""} ${statesController.statisticsData.last.followers?[index].lastName ?? ""}"
                              : statesController.statisticsData.last
                                          .followings?[index].followableUser !=
                                      null
                                  ? "${statesController.statisticsData.last.followings?[index].followableUser?.firstName ?? ""} ${statesController.statisticsData.last.followings?[index].followableUser?.lastName ?? ""}"
                                  : statesController
                                          .statisticsData
                                          .last
                                          .followings?[index]
                                          .followablePage
                                          ?.displayName ??
                                      "",
                          subTitle: isFollowers!
                              ? (statesController.statisticsData.last
                                      .followers?[index].address ??
                                  "")
                              : statesController
                                              .statisticsData
                                              .last
                                              .followings?[index]
                                              .followablePage !=
                                          null &&
                                      statesController
                                              .statisticsData
                                              .last
                                              .followings?[index]
                                              .followablePage
                                              ?.pageableType ==
                                          PageTypeEnums.Vendor.name
                                  ? AppTexts.business
                                  : (statesController
                                          .statisticsData
                                          .last
                                          .followings?[index]
                                          .followablePage
                                          ?.pageableType ??
                                      ""),
                          isFollowed: isFollowers!
                              ? (statesController.statisticsData.last
                                      .followers![index].isFollowed ??
                                  false)
                              : true,
                          onPressed: () {
                            if (isFollowers!) {
                              Get.find<DiscoverSearchController>()
                                  .goToUserDetailsScreen(
                                      statesController.statisticsData.last
                                          .followers![index],
                                      removeController: false);
                            } else {
                              if (statesController.statisticsData.last
                                      .followings![index].followableType ==
                                  PageTypeEnums.Page.name) {
                                if (statesController
                                        .statisticsData
                                        .last
                                        .followings![index]
                                        .followablePage
                                        ?.pageableType ==
                                    PageTypeEnums.Politician.name) {
                                  Get.find<DiscoverSearchController>()
                                      .goToPoliticiansDetailsScreen(
                                          statesController
                                              .statisticsData
                                              .last
                                              .followings![index]
                                              .followablePage!
                                              .pageableId!,
                                          statesController
                                              .statisticsData
                                              .last
                                              .followings![index]
                                              .followablePage!
                                              .id!,
                                          removeController: true);
                                } else if (statesController
                                        .statisticsData
                                        .last
                                        .followings![index]
                                        .followablePage
                                        ?.pageableType ==
                                    PageTypeEnums.Political_Party.name
                                        .replaceAll("_", " ")) {
                                  Get.find<DiscoverSearchController>()
                                      .goToPartyDetailsScreen(
                                          statesController
                                              .statisticsData
                                              .last
                                              .followings![index]
                                              .followablePage!
                                              .pageableId!,
                                          statesController
                                              .statisticsData
                                              .last
                                              .followings![index]
                                              .followablePage!
                                              .id!,
                                          isPrivate: false);
                                } else if (statesController
                                        .statisticsData
                                        .last
                                        .followings![index]
                                        .followablePage
                                        ?.pageableType ==
                                    PageTypeEnums.Organization.name) {
                                  Get.find<DiscoverSearchController>()
                                      .goToOrganizationDetailsScreen(
                                          statesController
                                              .statisticsData
                                              .last
                                              .followings![index]
                                              .followablePage!
                                              .pageableId!,
                                          statesController
                                              .statisticsData
                                              .last
                                              .followings![index]
                                              .followablePage!
                                              .id!,
                                          isPrivate: false);
                                } else if (statesController
                                        .statisticsData
                                        .last
                                        .followings![index]
                                        .followablePage
                                        ?.pageableType ==
                                    PageTypeEnums.Vendor.name) {
                                  Get.find<DiscoverSearchController>()
                                      .goToVendorDetailsScreen(
                                          statesController
                                              .statisticsData
                                              .last
                                              .followings![index]
                                              .followablePage!
                                              .pageableId!,
                                          statesController
                                              .statisticsData
                                              .last
                                              .followings![index]
                                              .followablePage!
                                              .id!,
                                          isPrivate: false);
                                }
                              } else {
                                Get.find<DiscoverSearchController>()
                                    .goToUserDetailsScreen(
                                        statesController.statisticsData.last
                                            .followings![index].followableUser!,
                                        removeController: false);
                              }
                            }
                          },
                          onFollowTap: () {
                            if (isFollowers!) {
                              statesController.followOnTap(
                                  statesController.statisticsData.last
                                      .followers![index]!.id!,
                                  Get.find<UserController>()
                                      .userModel
                                      .value
                                      .id!,
                                  fromFollowers: true);
                            }
                          },
                          unfollowOnTap: () {
                            if (isFollowers!) {
                              log("in unfollow");
                              statesController.unFollowOnTap(
                                  statesController.statisticsData.last
                                      .followers![index].id!,
                                  Get.find<UserController>()
                                      .userModel
                                      .value
                                      .id!);
                            } else {
                              statesController.unFollowOnTap(
                                  statesController.statisticsData.last
                                      .followings![index].followableId!,
                                  Get.find<UserController>()
                                      .userModel
                                      .value
                                      .id!,
                                  fromFollowers: false);
                            }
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
