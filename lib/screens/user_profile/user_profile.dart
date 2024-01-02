import 'dart:math' as math;

import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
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
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/box_shadow.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_info_note.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/user_profile/components/user_detail_tab.dart';
import 'package:select_elect/screens/user_profile/components/user_profile_image.dart';
import 'package:select_elect/screens/user_profile/components/user_states.dart';
import 'package:select_elect/screens/user_profile/components/user_timeline.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

import 'components/user_media.dart';

class UserProfile extends StatelessWidget {
  final int index;

  const UserProfile({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<ProfileViewController>(builder: (profileViewCon) {
      return DefaultTabController(
        length: 3,
        child: Scaffold(
            backgroundColor: AppColors.background,
            appBar: customAppBar(
              showBackButton: true,
              title:
                  profileViewCon.userProfileDetailsList[index].isPublicView ==
                          true
                      ? ""
                      : AppTexts.myProfile,
              centerTitle: false,
              scrollUnderElevation: 0.0,
              actions: [
                CommonIconButton(
                  onTap: () {
                    Get.find<DiscoverSearchController>().isGeneralSearch.value =
                        true;
                    Get.toNamed(routeSearch);
                  },
                  svg: AppAssets.search,
                  showBorder: false,
                ),
                CommonPopUpMenuButton(
                  items: profileViewCon
                              .userProfileDetailsList[index].isPublicView ==
                          true
                      ? [
                          [AppTexts.share, AppAssets.share1],
                          [AppTexts.copyText, AppAssets.copy],
                          [AppTexts.block, AppAssets.blockSvgBlack],
                          [AppTexts.report, AppAssets.reportWhiteSvg]
                        ]
                      : [
                          [AppTexts.share, AppAssets.share1],
                          [AppTexts.copyText, AppAssets.copy],
                          [AppTexts.editProfile, AppAssets.editPencilWhite]
                        ],
                  onSelected: (int value) async {
                    if (value == 0) {
                      Uri? profileUrl = await generateDynamicLinkForPageProfile(
                          profileViewCon
                              .userProfileDetailsList[index].userGlobal!.id!,
                          PageTypeEnums.User);
                      await shareIndent(
                          profileViewCon.userProfileDetailsList[index]
                                  .userGlobal!.firstName! +
                              profileViewCon.userProfileDetailsList[index]
                                  .userGlobal!.lastName!,
                          "${profileUrl?.toString()}");
                    } else if (value == 1) {
                      Uri? profileUrl = await generateDynamicLinkForPageProfile(
                          profileViewCon
                              .userProfileDetailsList[index].userGlobal!.id!,
                          PageTypeEnums.User);
                      FlutterClipboard.copy("${profileUrl?.toString()}")
                          .then((value) {
                        Util.showToast("Copied");
                      });
                    } else if (value == 2) {
                      if (profileViewCon
                              .userProfileDetailsList[index].isPublicView ==
                          false) {
                        Get.toNamed(routeEditVendorProfile);
                      } else {
                        Util().blockUserPageDialog(
                            profileViewCon
                                .userProfileDetailsList[index].userGlobal!,
                            Get.find<UserController>().userModel.value.id!);
                      }
                    } else if (value == 3 &&
                        profileViewCon
                                .userProfileDetailsList[index].isPublicView ==
                            true) {
                      Get.back();
                      Get.find<CommonApiController>()
                              .localReportModel
                              ?.reportableId =
                          profileViewCon
                              .userProfileDetailsList[index].userGlobal!.id!;
                      Get.find<CommonApiController>()
                          .localReportModel
                          ?.reportableType = ReportTypeEnums.User.name;
                      Get.toNamed(routeReport);
                      Get.toNamed(routeReport,
                          arguments: {"reportFrom": "User"});
                    }
                  },
                ),
              ],
            ),
            body: NestedScrollView(
              controller: profileViewCon
                  .userProfileDetailsList[index].profileScrollController,
              floatHeaderSlivers: false,
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: UserProfileImage(
                      coverImage: profileViewCon.userProfileDetailsList[index]
                              .userGlobal?.coverImage ??
                          "",
                      profile: profileViewCon.userProfileDetailsList[index]
                              .userGlobal?.profileImage ??
                          "",
                      isPublicView: profileViewCon
                          .userProfileDetailsList[index].isPublicView,
                      profilePicOnTap:
                          Get.find<UserController>().pickProfilePicture,
                      coverPicOnTap:
                          Get.find<UserController>().pickCoverPicture,
                      errorImage: getFirstLetterOfNames(
                          profileViewCon.userProfileDetailsList[index]
                                  .userGlobal?.firstName ??
                              " ",
                          profileViewCon.userProfileDetailsList[index]
                                  .userGlobal?.lastName ??
                              " "),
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
                      index: index,
                      politicianName:
                          "${profileViewCon.userProfileDetailsList[index].userGlobal?.firstName ?? ""} ${profileViewCon.userProfileDetailsList[index].userGlobal?.lastName ?? ""}",
                      position: (profileViewCon.userProfileDetailsList[index]
                                      .userGlobal?.partyAffiliationId !=
                                  null &&
                              profileViewCon.userProfileDetailsList[index]
                                      .userGlobal?.partyAffiliationId !=
                                  0)
                          ? Get.find<AppConfigController>().getPartyNameFromId(
                              profileViewCon.userProfileDetailsList[index]
                                  .userGlobal!.partyAffiliationId!)
                          : "",
                      following: profileViewCon.userProfileDetailsList[index]
                              .userGlobal?.followingsCount
                              ?.toString() ??
                          "0",
                      followers: profileViewCon.userProfileDetailsList[index]
                              .userGlobal?.followersCount
                              ?.toString() ??
                          "0",
                      isFollowed: profileViewCon.userProfileDetailsList[index]
                                  .userGlobal?.isFollowed ==
                              true
                          ? 1
                          : 0,
                      endorsed: profileViewCon.userProfileDetailsList[index]
                              .userGlobal?.endorsedCount
                              ?.toString() ??
                          "0",
                      volunteered: profileViewCon.userProfileDetailsList[index]
                              .userGlobal?.volunteeredCount
                              ?.toString() ??
                          "0",
                      editProfileOnTap: () {
                        Get.toNamed(routeEditUserProfile, arguments: index);
                      },
                      followOnTap: () {
                        UserGlobal user = profileViewCon
                            .userProfileDetailsList[index].userGlobal!;
                        followUnFollowDataController.followUnFollowOnTap(
                            user, FollowablePlaces.userDetails,
                            pageType: PageTypeEnums.User,
                            isGeneralSearch: false);
                      },
                      followingOnTap: () {
                        Get.find<FollowUnFollowDataController>()
                            .userFollowingsCountOnTap(profileViewCon
                                .userProfileDetailsList[index].userGlobal!);
                      },
                      followersOnTap: () {
                        Get.find<FollowUnFollowDataController>()
                            .userFollowersCountOnTap(profileViewCon
                                .userProfileDetailsList[index].userGlobal!);
                      },
                      endorsedOnTap: () {
                        Get.find<EndorsementsDataController>()
                            .userEndorsedCountOnTap(profileViewCon
                                .userProfileDetailsList[index].userGlobal!);
                      },
                      volunteeredOnTap: () {
                        Get.find<VolunteersDataController>()
                            .userVolunteeredCountOnTap(profileViewCon
                                .userProfileDetailsList[index].userGlobal!);
                      },
                      isPublicView: profileViewCon
                          .userProfileDetailsList[index].isPublicView,
                    ),
                  ),
                  if (profileViewCon
                          .userProfileDetailsList[index].isProfileLocked ==
                      false)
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
                if (profileViewCon
                        .userProfileDetailsList[index].isProfileLocked ==
                    false) {
                  return Container(
                    color: AppColors.background,
                    child: Column(
                      children: [
                        Expanded(
                          child: TabBarView(
                            children: [
                              UserDetailTab(index: index),
                              UserTimeLine(
                                isPrivateView: !(profileViewCon
                                    .userProfileDetailsList[index]
                                    .isPublicView),
                                profileIndex: index,
                              ),
                              UserMedia(
                                profileIndex: index,
                              ),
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
                        "${profileViewCon.userProfileDetailsList[index].userGlobal!.lastName} ${AppTexts.lockedProfile}",
                    description: AppTexts.lockedProfileDetail,
                  );
                }
              }),
            ),
            floatingActionButton: profileViewCon
                        .userProfileDetailsList[index].isPublicView ==
                    false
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
                            Util().createPostOrPoll(
                                profileViewCon.userProfileDetailsList[index]
                                    .userGlobal!.id!,
                                PageTypeEnums.User,
                                TimelineTypeEnums.UserTimeline);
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
                : null),
      );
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
