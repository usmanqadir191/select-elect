import 'dart:developer';
import 'dart:math' as math;

import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/endorsements_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/follow_unfollow_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/like_unlike_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/volunteers_data_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/shimmer/profile_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_details.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_image.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_stats.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_timeline.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/politician_drawer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PoliticianProfile extends StatelessWidget {
  final bool? isPrivateView;
  final bool? fromProfile;

  const PoliticianProfile(
      {super.key, this.isPrivateView = false, this.fromProfile});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return GetBuilder<PoliticianController>(builder: (politicianController) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
            showBackButton: true,
            title: homeController.isProfileScroll.isTrue &&
                    politicianController.politicianDetail?.firstName != null
                ? "${politicianController.politicianDetail?.page?.displayName}"
                : "",
            centerTitle: false,
            actions: [
              const PoliticianDrawer(),
              GestureDetector(
                onTap: () {
                  Get.toNamed(routeProfileCompare);
                },
                child: SvgPicture.asset(
                  AppAssets.compare,
                ),
              ),
              WidgetSpacer(
                width: 12.w,
              ),
              SvgPicture.asset(
                AppAssets.search,
              ),
              WidgetSpacer(
                width: 4.w,
              ),
              CommonPopUpMenuButton(
                items: isPrivateView!
                    ? [
                        [AppTexts.share, AppAssets.share1],
                        [AppTexts.copyLink, AppAssets.copyLinkWhite],
                        [AppTexts.report, AppAssets.reportWhiteSvg]
                      ]
                    : null,
                onSelected: (value) async {
                  if (value == 0) {
                    Uri? profileUrl = await generateDynamicLinkForPageProfile(
                        politicianController.politicianDetail!.id!,
                        PageTypeEnums.Politician);
                    await shareIndent(
                        politicianController
                            .politicianDetail!.page!.displayName!,
                        "${profileUrl?.toString()}");
                  } else if (value == 1) {
                    Uri? profileUrl = await generateDynamicLinkForPageProfile(
                        politicianController.politicianDetail!.id!,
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
            ],
          ),
          body: politicianController.politicianDetail == null
              ? const Center(child: ProfileShimmer())
              : politicianController.politicianDetail != null &&
                      politicianController.politicianDetail?.firstName == null
                  ? const Center(
                      child: ProfileShimmer(
                      showDataNotFound: true,
                    ))
                  : DefaultTabController(
                      length: 2,
                      child: NestedScrollView(
                        controller: homeController.scrollController,
                        floatHeaderSlivers: false,
                        headerSliverBuilder: (context, innerBoxIsScrolled) {
                          return [
                            if (politicianController.politicianDetail?.page
                                        ?.isUnderReview ==
                                    true &&
                                isPrivateView == true)
                              SliverToBoxAdapter(
                                child: Container(
                                  color: AppColors.primary100,
                                  padding: EdgeInsets.symmetric(
                                      horizontal: 16.w, vertical: 12.h),
                                  child: Row(
                                    mainAxisAlignment:
                                        MainAxisAlignment.spaceBetween,
                                    children: [
                                      Expanded(
                                        child: Row(
                                          children: [
                                            SvgPicture.asset(AppAssets.info),
                                            WidgetSpacer(
                                              width: 12.w,
                                            ),
                                            Text(
                                              AppTexts.thisProfileUnderReview,
                                              style: AppTextStyle.bodyNormalBold
                                                  .copyWith(
                                                      color: AppColors.primary),
                                            ),
                                          ],
                                        ),
                                      ),
                                      GestureDetector(
                                        onTap: () {
                                          politicianController
                                              .closeUnderReviewMessage();
                                        },
                                        child: Padding(
                                          padding: EdgeInsets.symmetric(
                                              horizontal: 8.w),
                                          child:
                                              SvgPicture.asset(AppAssets.cross),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ),
                            SliverToBoxAdapter(
                              child: PoliticianProfileImage(
                                coverImage: politicianController
                                    .politicianDetail?.page?.bannerImage,
                                profile: politicianController
                                    .politicianDetail?.page?.profileImage,
                                errorImage: splitFullNameToFirstAndLastName(
                                  politicianController.politicianDetail?.page
                                          ?.displayName ??
                                      "",
                                ),
                                isPublicView: !isPrivateView!,
                                profilePicOnTap:
                                    politicianController.pickProfilePicture,
                                coverPicOnTap:
                                    politicianController.pickCoverPicture,
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: WidgetSpacer(
                                height: 7.h,
                              ),
                            ),
                            SliverToBoxAdapter(
                              child: PoliticianStats(
                                isPolitician: politicianController
                                    .politicianDetail?.page?.pageableType
                                    ?.toLowerCase()
                                    .contains("politician"),
                                isPrivateView: isPrivateView,
                                partyName: (politicianController
                                                .politicianDetail!
                                                .politicalExperiences
                                                ?.isNotEmpty ??
                                            false) &&
                                        (politicianController
                                                    .currentPositionStatus
                                                    .value
                                                    .partyAffiliationId !=
                                                null &&
                                            politicianController
                                                    .currentPositionStatus
                                                    .value
                                                    .partyAffiliationId
                                                    .toString() !=
                                                "0")
                                    ? (Get.find<AppConfigController>()
                                        .getPartyNameFromId(politicianController
                                            .currentPositionStatus
                                            .value
                                            .partyAffiliationId!))
                                    : null,
                                politicianName:
                                    "${politicianController.politicianDetail?.page?.displayName}",
                                position: politicianController
                                        .currentPositionStatus
                                        .value
                                        .position
                                        ?.positionName ??
                                    "",
                                state: politicianController
                                            .currentPositionStatus
                                            .value
                                            .stateId !=
                                        null
                                    ? Get.find<AppConfigController>()
                                        .getStateNameFromId(politicianController
                                            .currentPositionStatus
                                            .value
                                            .stateId!)
                                    : null,
                                positionDate: "(Jan 20, 2021 – Present)",
                                followers: politicianController
                                    .politicianDetail!
                                    .page!
                                    .user!
                                    .followersCount
                                    .toString(),
                                endorsedCount: politicianController
                                        .politicianDetail!
                                        .page!
                                        .user!
                                        .endorsedCount
                                        ?.toString() ??
                                    "0",
                                endorsements: politicianController
                                        .politicianDetail!
                                        .page!
                                        .user!
                                        .endorsementCount
                                        ?.toString() ??
                                    "0",
                                likes: politicianController
                                    .politicianDetail!.page!.likesCount
                                    .toString(),
                                volunteers: politicianController
                                    .politicianDetail!.page!.volunteersCount
                                    .toString(),
                                announceCandidacyModel: politicianController
                                    .politicianDetail?.candidacyDetails,
                                followOnTap: () {
                                  UserGlobal user = politicianController
                                      .politicianDetail!.page!.user!;
                                  user.page = politicianController
                                      .politicianDetail!.page!;
                                  followUnFollowDataController
                                      .followUnFollowOnTap(user,
                                          FollowablePlaces.politicianDetail,
                                          pageType: PageTypeEnums.Politician,
                                          isGeneralSearch: false);
                                },
                                isFollowed: politicianController
                                            .politicianDetail
                                            ?.page
                                            ?.user
                                            ?.isFollowed ==
                                        true
                                    ? 1
                                    : 0,
                                isVolunteered: politicianController
                                    .politicianDetail?.page?.isVolunteered,
                                isEndorsed: politicianController
                                    .politicianDetail?.page?.user?.isEndorsed,
                                isLiked: politicianController
                                            .politicianDetail?.page?.isLiked ==
                                        true
                                    ? 1
                                    : 0,
                                endorseOnTap: politicianController
                                            .politicianDetail
                                            ?.page
                                            ?.user
                                            ?.isEndorsed ==
                                        true
                                    ? null
                                    : () {
                                        politicianController
                                            .goToEndorsementRoute();
                                        Get.toNamed(routeEndorse);
                                      },
                                followerOnTap: () {
                                  try {
                                    Get.find<FollowUnFollowDataController>()
                                        .politicianFollowersCountOnTap(
                                            politicianController
                                                .politicianDetail!.page!,
                                            isPrivate: isPrivateView);
                                  } catch (e) {
                                    log("exception ${e.toString()}");
                                  }
                                },
                                likeOnTap: politicianController
                                            .politicianDetail?.page?.isLiked ==
                                        true
                                    ? politicianController.unlikeButtonOnTap
                                    : politicianController.likeButtonOnTap,
                                likesOnTap: () {
                                  Get.find<LikeUnLikeDataController>()
                                      .politicianLikesCountOnTap(
                                          politicianController
                                              .politicianDetail!.page!,
                                          isPrivate: isPrivateView);
                                },
                                endorsementOnTap: () {
                                  Get.find<EndorsementsDataController>()
                                      .politicianEndorsementsOnTap(
                                          politicianController
                                              .politicianDetail!.page!,
                                          isPrivateView: isPrivateView);
                                },
                                endorseByOnTap: () {
                                  Get.find<EndorsementsDataController>()
                                      .politicianEndorsedOnTap(
                                          politicianController
                                              .politicianDetail!.page!,
                                          isPrivateView: isPrivateView);
                                },
                                becomeVolunteerOnTap: () {
                                  politicianController.politicianDetail?.page
                                              ?.isVolunteered ==
                                          true
                                      ? politicianController
                                          .goToUpdateVolunteerDetails(
                                              politicianController
                                                  .politicianDetail!
                                                  .page!
                                                  .volunteerModel!)
                                      : politicianController
                                          .goToVolunteerRoute();
                                },
                                editProfileOnTap: () {
                                  Get.toNamed(routeEditPoliticianProfile);
                                },
                                removeCandidacyOnTap: politicianController
                                            .politicianDetail
                                            ?.candidacyDetails !=
                                        null
                                    ? () {
                                        Util.deletePoliticianPage(
                                            AppTexts.removeCandidacy,
                                            AppTexts
                                                .removeCandidacyConfirmation,
                                            () {
                                          Get.back();
                                          politicianController
                                              .deletedCandidacyDetailsRequest(
                                                  politicianController
                                                      .politicianDetail!
                                                      .candidacyDetails!
                                                      .id!);
                                        });
                                      }
                                    : null,
                                volunteerOnTap: () {
                                  Get.find<VolunteersDataController>()
                                      .politicianVolunteersCountOnTap(
                                          politicianController
                                              .politicianDetail!.page!,
                                          isPrivate: isPrivateView);
                                },
                                isOfficial: politicianController
                                            .politicianDetail
                                            ?.page
                                            ?.isOfficial ==
                                        1
                                    ? true
                                    : false,
                              ),
                            ),
                            SliverPersistentHeader(
                              pinned: true,
                              floating: false,
                              delegate: _SliverAppBarDelegate(
                                  maxHeight: 60.h,
                                  minHeight: 60.h,
                                  child: commonTabBar(homePoliticianProfile)),
                            ),
                          ];
                        },
                        body: Container(
                          color: AppColors.background,
                          child: Column(
                            children: [
                              Expanded(
                                child: TabBarView(
                                  children: [
                                    RefreshIndicator(
                                        onRefresh: () async {
                                          politicianController
                                              .refreshThePoliticianProfile(
                                                  isPrivate: isPrivateView);
                                        },
                                        child: const PoliticianDetails()),
                                    RefreshIndicator(
                                      onRefresh: () async {
                                        politicianController
                                            .refreshThePoliticianProfile(
                                                isPrivate: isPrivateView);
                                      },
                                      child: Container(
                                          color: AppColors.generalBG1,
                                          child: PoliticianTimeLine(
                                            fromProfile:
                                                isPrivateView! ? true : false,
                                          )),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),
        );
      });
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
