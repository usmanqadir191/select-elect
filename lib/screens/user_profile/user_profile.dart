import 'dart:math' as math;

import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/endorsements_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/follow_unfollow_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/volunteers_data_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/box_shadow.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_info_note.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/user_profile/components/user_profile_image.dart';
import 'package:select_elect/screens/user_profile/components/user_states.dart';
import 'package:select_elect/screens/user_profile/components/user_timeline.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

import 'components/user_media.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileViewController>(builder: (profileViewCon) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
            showBackButton: true,
            title: profileViewCon.isPublicView.value == true
                ? ""
                : AppTexts.myProfile,
            centerTitle: false,
            scrollUnderElevation: 0.0,
            actions: [
              AppBarActionButton(
                  onTap: () {
                    ///TODO of search from user profile
                  },
                  svg: AppAssets.search),
              WidgetSpacer(
                width: 4.w,
              ),
              CommonPopUpMenuButton(
                items: profileViewCon.isPublicView.value == true
                    ? [
                        [AppTexts.share, AppAssets.share1],
                        [AppTexts.copyText, AppAssets.copy],
                        [AppTexts.report, AppAssets.reportWhiteSvg]
                      ]
                    : [
                        [AppTexts.share, AppAssets.share1],
                        [AppTexts.copyText, AppAssets.copy]
                      ],
                onSelected: (int value) async {
                  if (value == 0) {
                    Uri? profileUrl = await generateDynamicLinkForPageProfile(
                        profileViewCon.userGlobal.value.id!,
                        PageTypeEnums.User);
                    await shareIndent(
                        profileViewCon.userGlobal.value.firstName! +
                            profileViewCon.userGlobal.value.lastName!,
                        "${profileUrl?.toString()}");
                  } else if (value == 1) {
                    Uri? profileUrl = await generateDynamicLinkForPageProfile(
                        profileViewCon.userGlobal.value.id!,
                        PageTypeEnums.Politician);
                    FlutterClipboard.copy("${profileUrl?.toString()}")
                        .then((value) {
                      Util.showToast("Copied");
                    });
                  } else if (value == 2) {
                    Get.toNamed(routeReport,
                        arguments: {"reportFrom": "Politician"});
                  }
                },
              ),
              WidgetSpacer(
                width: 16.w,
              ),
            ],
          ),
          body: DefaultTabController(
            length: 2,
            child: NestedScrollView(
              controller: profileViewCon.scrollController,
              floatHeaderSlivers: false,
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: UserProfileImage(
                      coverImage:
                          profileViewCon.userGlobal.value.coverImage ?? "",
                      profile:
                          profileViewCon.userGlobal.value.profileImage ?? "",
                      isPublicView: profileViewCon.isPublicView.value,
                      profilePicOnTap:
                          Get.find<UserController>().pickProfilePicture,
                      coverPicOnTap:
                          Get.find<UserController>().pickCoverPicture,
                      errorImage: getFirstLetterOfNames(
                          profileViewCon.userGlobal.value.firstName ?? " ",
                          profileViewCon.userGlobal.value.lastName ?? " "),
                      size: 30.sp,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: WidgetSpacer(
                      height: 8.h,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: UserStates(
                      politicianName:
                          "${profileViewCon.userGlobal.value.firstName ?? ""} ${profileViewCon.userGlobal.value.lastName ?? ""}",
                      position:
                          (profileViewCon.userGlobal.value.partyAffiliationId !=
                                      null &&
                                  profileViewCon.userGlobal.value
                                          .partyAffiliationId !=
                                      0)
                              ? Get.find<AppConfigController>()
                                  .getPartyNameFromId(profileViewCon
                                      .userGlobal.value.partyAffiliationId!)
                              : "",
                      following: profileViewCon.userGlobal.value.followingsCount
                              ?.toString() ??
                          "0",
                      followers: profileViewCon.userGlobal.value.followersCount
                              ?.toString() ??
                          "0",
                      isFollowed:
                          profileViewCon.userGlobal.value.isFollowed == true
                              ? 1
                              : 0,
                      endorsed: profileViewCon.userGlobal.value.endorsedCount
                              ?.toString() ??
                          "0",
                      volunteered: profileViewCon
                              .userGlobal.value.volunteeredCount
                              ?.toString() ??
                          "0",
                      editProfileOnTap: () {
                        Get.toNamed(routeEditUserProfile);
                      },
                      followOnTap: () {
                        profileViewCon.followUnFollowOnTap(
                            profileViewCon.userGlobal.value.isFollowed == true
                                ? 1
                                : 0,
                            profileViewCon.userGlobal.value.id!,
                            Get.find<UserController>().userModel.value.id!);
                      },
                      followingOnTap: () {
                        Get.find<FollowUnFollowDataController>()
                            .userFollowingsCountOnTap(
                                profileViewCon.userGlobal.value);
                      },
                      followersOnTap: () {
                        Get.find<FollowUnFollowDataController>()
                            .userFollowersCountOnTap(
                                profileViewCon.userGlobal.value);
                      },
                      endorsedOnTap: () {
                        Get.find<EndorsementsDataController>()
                            .userEndorsedCountOnTap(
                                profileViewCon.userGlobal.value);
                      },
                      volunteeredOnTap: () {
                        Get.find<VolunteersDataController>()
                            .userVolunteeredCountOnTap(
                                profileViewCon.userGlobal.value);
                      },
                      isPublicView: profileViewCon.isPublicView.value,
                    ),
                  ),
                  if (profileViewCon.isProfileLocked.value == false)
                    SliverPersistentHeader(
                      pinned: true,
                      floating: false,
                      delegate: _SliverAppBarDelegate(
                        maxHeight: 54.h,
                        minHeight: 54.h,
                        child: Container(child: commonTabBar(userProfileTabs)),
                      ),
                    ),
                ];
              },
              body: GetBuilder<MediaPreviewController>(
                  builder: (mediaPreviewCon) {
                if (profileViewCon.isProfileLocked.value == false) {
                  return Container(
                    color: AppColors.background,
                    child: Column(
                      children: [
                        Expanded(
                          child: TabBarView(
                            // controller: _tabController,
                            children: [
                              UserTimeLine(
                                isPrivateView:
                                    !(profileViewCon.isPublicView.value),
                              ),
                              const UserMedia(),
                            ],
                          ),
                        ),
                      ],
                    ),
                  );
                } else {
                  return CommonInfoNote(
                    imagePath: AppAssets.shield,
                    title:
                        "${profileViewCon.userGlobal.value.lastName} ${AppTexts.lockedProfile}",
                    description: AppTexts.lockedProfileDetail,
                  );
                }
              }),
            ),
          ),
          floatingActionButton: profileViewCon.isPublicView.value == false
              ? Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      decoration:
                          BoxDecoration(shape: BoxShape.circle, boxShadow: [
                        CustomBoxShadow.boxShadow(
                            color: AppColors.primary700.withOpacity(
                              0.32,
                            ),
                            blurRadius: 40,
                            spreadRadius: 0,
                            offset: const Offset(0, 12)),
                      ]),
                      child: CommonIconButton(
                        onTap: () {
                          Get.find<HomeController>()
                              .createPostModel
                              .value
                              .typeId = profileViewCon.userGlobal.value.id!;
                          Get.find<HomeController>()
                              .createPostModel
                              .value
                              .type = PageTypeEnums.User;
                          Get.find<HomeController>()
                              .createPostModel
                              .value
                              .pageType = PageTypeEnums.User;
                          Get.toNamed(routeCreatePost);
                        },
                        svg: AppAssets.add,
                        showBorder: false,
                        boxShape: BoxShape.circle,
                        iconSize: 20.h,
                        padding: EdgeInsets.all(18.h),
                        fillColor: AppColors.primary,
                        iconColor: AppColors.white,
                      ),
                    ),
                  ],
                )
              : null);
    });
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  final double minHeight;
  final double maxHeight;
  final Widget child;

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => math.max(maxHeight, minHeight);

  @override
  Widget build(
      BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
