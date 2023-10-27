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
                  "${isFollowers! ? statesController.followersCount : statesController.followingsCount} ${isFollowers! ? AppTexts.followers : AppTexts.following}",
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 18.h,
            ),
            if (isFollowers!
                ? statesController.followers == null
                : statesController.followings == null)
              const Expanded(
                child: ListViewShimmer(
                  totalItems: 8,
                ),
              )
            else if (isFollowers!
                ? statesController.followers?.isEmpty ?? true
                : statesController.followings?.isEmpty ?? true)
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
                ? statesController.followers?.isNotEmpty ?? false
                : statesController.followings?.isNotEmpty ?? false)
              Expanded(
                child: ListView.builder(
                  controller: isFollowers!
                      ? statesController.followersScrollController
                      : statesController.followingsScrollController,
                  itemCount: statesController.isLoadingMoreData.isFalse
                      ? (isFollowers!
                          ? statesController.followers?.length ?? 0
                          : statesController.followings?.length ?? 0)
                      : (isFollowers!
                              ? statesController.followers?.length ?? 0
                              : statesController.followings?.length ?? 0) +
                          1,
                  physics: const BouncingScrollPhysics(),
                  itemBuilder: (context, index) {
                    if ((isFollowers! &&
                            index == statesController.followers?.length) ||
                        (isFollowers == false &&
                            index == statesController.followings?.length)) {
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
                              ? (statesController.followers?[index].followerable
                                      ?.profileImage ??
                                  "")
                              : statesController
                                          .followings?[index].followableUser !=
                                      null
                                  ? (statesController.followings?[index]
                                          .followableUser?.profileImage ??
                                      "")
                                  : (statesController.followings?[index]
                                          .followablePage?.profileImage ??
                                      ""),
                          title: isFollowers!
                              ? "${statesController.followers?[index].followerable?.firstName ?? ""} ${statesController.followers?[index].followerable?.lastName ?? ""}"
                              : statesController
                                          .followings?[index].followableUser !=
                                      null
                                  ? "${statesController.followings?[index].followableUser?.firstName ?? ""} ${statesController.followings?[index].followableUser?.lastName ?? ""}"
                                  : statesController.followings?[index]
                                          .followablePage?.displayName ??
                                      "",
                          subTitle: isFollowers!
                              ? (statesController.followers?[index].followerable
                                      ?.address ??
                                  "")
                              : statesController.followings?[index]
                                              .followablePage !=
                                          null &&
                                      statesController.followings?[index]
                                              .followablePage?.pageableType ==
                                          PageTypeEnums.Vendor.name
                                  ? AppTexts.business
                                  : (statesController.followings?[index]
                                          .followablePage?.pageableType ??
                                      ""),
                          isFollowed: isFollowers!
                              ? (statesController.followers![index].followerable
                                      ?.isFollowed ??
                                  false)
                              : true,
                          onPressed: () {
                            if (isFollowers!) {
                              Get.find<DiscoverSearchController>()
                                  .goToUserDetailsScreen(
                                      statesController
                                          .followers![index].followerable!,
                                      removeController: false);
                            } else {
                              if (statesController
                                      .followings![index].followableType ==
                                  PageTypeEnums.Page.name) {
                                if (statesController.followings![index]
                                        .followablePage?.pageableType ==
                                    PageTypeEnums.Politician.name) {
                                  Get.find<DiscoverSearchController>()
                                      .goToPoliticiansDetailsScreen(
                                          statesController.followings![index]
                                              .followablePage!.pageableId!,
                                          statesController.followings![index]
                                              .followablePage!.id!,
                                          removeController: true);
                                } else if (statesController.followings![index]
                                        .followablePage?.pageableType ==
                                    PageTypeEnums.Political_Party.name
                                        .replaceAll("_", " ")) {
                                  Get.find<DiscoverSearchController>()
                                      .goToPartyDetailsScreen(
                                          statesController.followings![index]
                                              .followablePage!.pageableId!,
                                          statesController.followings![index]
                                              .followablePage!.id!,
                                          isPrivate: false);
                                } else if (statesController.followings![index]
                                        .followablePage?.pageableType ==
                                    PageTypeEnums.Organization.name) {
                                  Get.find<DiscoverSearchController>()
                                      .goToOrganizationDetailsScreen(
                                          statesController.followings![index]
                                              .followablePage!.pageableId!,
                                          statesController.followings![index]
                                              .followablePage!.id!,
                                          isPrivate: false);
                                } else if (statesController.followings![index]
                                        .followablePage?.pageableType ==
                                    PageTypeEnums.Vendor.name) {
                                  Get.find<DiscoverSearchController>()
                                      .goToVendorDetailsScreen(
                                          statesController.followings![index]
                                              .followablePage!.pageableId!,
                                          statesController.followings![index]
                                              .followablePage!.id!,
                                          isPrivate: false);
                                }
                              } else {
                                Get.find<DiscoverSearchController>()
                                    .goToUserDetailsScreen(
                                        statesController
                                            .followings![index].followableUser!,
                                        removeController: false);
                              }
                            }
                          },
                          onFollowTap: () {
                            if (isFollowers!) {
                              statesController.followOnTap(
                                  statesController
                                      .followers![index].followerableType!,
                                  statesController
                                      .followers![index].followerable!.id!,
                                  PageTypeEnums.User.name,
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
                                  statesController
                                      .followers![index].followerableType!,
                                  statesController
                                      .followers![index].followerableId!,
                                  PageTypeEnums.User.name,
                                  Get.find<UserController>()
                                      .userModel
                                      .value
                                      .id!);
                            } else {
                              statesController.unFollowOnTap(
                                  statesController
                                      .followings![index].followableType!,
                                  statesController
                                      .followings![index].followableId!,
                                  PageTypeEnums.User.name,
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
