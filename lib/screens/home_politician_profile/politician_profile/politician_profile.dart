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
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/endorsements_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/follow_unfollow_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/like_unlike_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/volunteers_data_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/find_your_ballot/candidate.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/local_report_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_details.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_image.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_stats.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_timeline.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/politician_drawer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PoliticianProfile extends StatelessWidget {
  final int index;

  const PoliticianProfile({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return GetBuilder<PoliticianController>(builder: (politicianController) {
        log("value-->${politicianController.politicianDetailList[index].isPublicView}");

        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
            showBackButton: true,
            title: homeController.isProfileScroll.isTrue &&
                    politicianController.politicianDetailList.last
                            .politicianDetailModel.firstName !=
                        null
                ? "${politicianController.politicianDetailList.last.politicianDetailModel.page?.displayName}"
                : "",
            centerTitle: false,
            actions: [
              if (politicianController
                      .politicianDetailList[index].isPublicView ==
                  false)
                const PoliticianDrawer(),
              CommonIconButton(
                  padding: EdgeInsets.only(
                      top: 12.h, bottom: 11.h, left: 6.w, right: 6.w),
                  svg: AppAssets.compare,
                  showBorder: false,
                  onTap: () {
                    homeController.updateCompareListFromPoliticians(Candidates(
                        userId: politicianController
                            .politicianDetailList.last.politicianDetailModel.id,
                        politicianDetail: politicianController
                            .politicianDetailList.last.politicianDetailModel));
                    if (Get.find<HomeController>()
                            .comparePoliticiansListing
                            ?.isEmpty ??
                        true) {
                      Get.find<HomeController>()
                          .getPoliticiansToCompare(updatePage: false);
                    }
                    Get.toNamed(routeProfileCompare);
                  }),
              CommonIconButton(
                  padding: EdgeInsets.only(
                      top: 12.h, bottom: 11.h, left: 6.w, right: 6.w),
                  svg: AppAssets.search,
                  showBorder: false,
                  onTap: () {
                    Get.toNamed(routeSearch);
                  }),
              CommonPopUpMenuButton(
                items: politicianController
                            .politicianDetailList[index].isPublicView ==
                        false
                    ? [
                        [AppTexts.share, AppAssets.share1],
                        [AppTexts.copyLink, AppAssets.copyLinkWhite],
                        [AppTexts.edit, AppAssets.editSvg]
                      ]
                    : [
                        [AppTexts.share, AppAssets.share1],
                        [AppTexts.copyLink, AppAssets.copyLinkWhite],
                        [AppTexts.block, AppAssets.blockSvgBlack],
                        [AppTexts.report, AppAssets.reportWhiteSvg]
                      ],
                onSelected: (value) async {
                  if (value == 0) {
                    Uri? profileUrl = await generateDynamicLinkForPageProfile(
                        politicianController.politicianDetailList.last
                            .politicianDetailModel.id!,
                        PageTypeEnums.Politician);
                    await shareIndent(
                        politicianController.politicianDetailList.last
                            .politicianDetailModel.page!.displayName!,
                        "${profileUrl?.toString()}");
                  } else if (value == 1) {
                    Uri? profileUrl = await generateDynamicLinkForPageProfile(
                        politicianController.politicianDetailList.last
                            .politicianDetailModel.id!,
                        PageTypeEnums.Politician);
                    FlutterClipboard.copy("${profileUrl?.toString()}")
                        .then((value) {
                      Util.showToast("Copied");
                    });
                  } else if (value == 2) {
                    if (politicianController
                            .politicianDetailList[index].isPublicView ==
                        true) {
                      Util().blockUserPageDialog(
                          politicianController.politicianDetailList[index]
                              .politicianDetailModel.page!.user!,
                          Get.find<UserController>().userModel.value.id!);
                    } else {
                      Get.toNamed(routeEditPoliticianProfile);
                    }
                  } else if (value == 3 &&
                      politicianController
                              .politicianDetailList[index].isPublicView ==
                          true) {
                    Get.back();
                    Get.find<CommonApiController>().localReportModel =
                        LocalReportModel();
                    Get.find<CommonApiController>()
                            .localReportModel
                            ?.reportableId =
                        politicianController.politicianDetailList[index]
                            .politicianDetailModel.page!.user!.id!;
                    Get.find<CommonApiController>()
                        .localReportModel
                        ?.reportableType = ReportTypeEnums.User.name;
                    Get.toNamed(routeReport);
                    Get.toNamed(routeReport,
                        arguments: {"reportFrom": AppTexts.politician});
                  }
                },
              ),
            ],
          ),
          body: DefaultTabController(
            length: 2,
            child: NestedScrollView(
              controller: politicianController
                  .politicianDetailList.last.profileScrollController,
              floatHeaderSlivers: false,
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  // if (politicianController.politicianDetailList.last.politicianDetailModel.page
                  //             ?.isUnderReview ==
                  //         true &&
                  //     politicianController.politicianDetailList[index].isPublicView == false)
                  //   SliverToBoxAdapter(
                  //     child: Container(
                  //       color: AppColors.primary100,
                  //       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  //       child: Row(
                  //         mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  //         children: [
                  //           Expanded(
                  //             child: Row(
                  //               children: [
                  //                 SvgPicture.asset(AppAssets.info),
                  //                 WidgetSpacer(
                  //                   width: 12.w,
                  //                 ),
                  //                 Text(
                  //                   AppTexts.thisProfileUnderReview,
                  //                   style: AppTextStyle.bodyNormalBold
                  //                       .copyWith(color: AppColors.primary),
                  //                 ),
                  //               ],
                  //             ),
                  //           ),
                  //           GestureDetector(
                  //             onTap: () {
                  //               politicianController.closeUnderReviewMessage();
                  //             },
                  //             child: Padding(
                  //               padding: EdgeInsets.symmetric(horizontal: 8.w),
                  //               child: SvgPicture.asset(AppAssets.cross),
                  //             ),
                  //           ),
                  //         ],
                  //       ),
                  //     ),
                  //   ),
                  SliverToBoxAdapter(
                    child: PoliticianProfileImage(
                      coverImage: politicianController.politicianDetailList.last
                          .politicianDetailModel.page?.bannerImage,
                      profile: politicianController.politicianDetailList.last
                          .politicianDetailModel.page?.profileImage,
                      errorImage: splitFullNameToFirstAndLastName(
                        politicianController.politicianDetailList.last
                                .politicianDetailModel.page?.displayName ??
                            "",
                      ),
                      isPublicView: politicianController
                          .politicianDetailList[index].isPublicView,
                      profilePicOnTap: politicianController.pickProfilePicture,
                      coverPicOnTap: politicianController.pickCoverPicture,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: WidgetSpacer(
                      height: 7.h,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: PoliticianStats(
                      isPolitician: politicianController.politicianDetailList
                          .last.politicianDetailModel.page?.pageableType
                          ?.toLowerCase()
                          .contains("politician"),
                      isPrivateView: !politicianController
                          .politicianDetailList[index].isPublicView,
                      partyName: (politicianController
                                      .politicianDetailList
                                      .last
                                      .politicianDetailModel
                                      .politicalExperiences
                                      ?.isNotEmpty ??
                                  false) &&
                              (politicianController
                                          .politicianDetailList
                                          .last
                                          .currentPositionModel
                                          .partyAffiliationId !=
                                      null &&
                                  politicianController
                                          .politicianDetailList
                                          .last
                                          .currentPositionModel
                                          .partyAffiliationId
                                          .toString() !=
                                      "0")
                          ? (Get.find<AppConfigController>().getPartyNameFromId(
                              politicianController.politicianDetailList.last
                                  .currentPositionModel.partyAffiliationId!))
                          : null,
                      politicianName:
                          "${politicianController.politicianDetailList.last.politicianDetailModel.page?.displayName}",
                      position: politicianController.politicianDetailList.last
                              .currentPositionModel.position?.positionName ??
                          "",
                      state: politicianController.politicianDetailList.last
                                  .currentPositionModel.stateId !=
                              null
                          ? Get.find<AppConfigController>().getStateNameFromId(
                              politicianController.politicianDetailList.last
                                  .currentPositionModel.stateId!)
                          : null,
                      positionDate: "(Jan 20, 2021 – Present)",
                      followers: politicianController.politicianDetailList.last
                          .politicianDetailModel.page!.user!.followersCount
                          .toString(),
                      endorsedCount: politicianController
                              .politicianDetailList
                              .last
                              .politicianDetailModel
                              .page!
                              .user!
                              .endorsedCount
                              ?.toString() ??
                          "0",
                      endorsements: politicianController
                              .politicianDetailList
                              .last
                              .politicianDetailModel
                              .page!
                              .user!
                              .endorsementCount
                              ?.toString() ??
                          "0",
                      likes: politicianController.politicianDetailList.last
                          .politicianDetailModel.page!.likesCount
                          .toString(),
                      volunteers: politicianController.politicianDetailList.last
                          .politicianDetailModel.page!.volunteersCount
                          .toString(),
                      announceCandidacyModel: politicianController
                          .politicianDetailList
                          .last
                          .politicianDetailModel
                          .candidacyDetails,
                      followOnTap: () {
                        UserGlobal user = politicianController
                            .politicianDetailList
                            .last
                            .politicianDetailModel
                            .page!
                            .user!;
                        user.page = politicianController.politicianDetailList
                            .last.politicianDetailModel.page!;
                        followUnFollowDataController.followUnFollowOnTap(
                            user, FollowablePlaces.politicianDetail,
                            pageType: PageTypeEnums.Politician,
                            isGeneralSearch: false);
                      },
                      isFollowed: politicianController
                                  .politicianDetailList
                                  .last
                                  .politicianDetailModel
                                  .page
                                  ?.user
                                  ?.isFollowed ==
                              true
                          ? 1
                          : 0,
                      isVolunteered: politicianController.politicianDetailList
                          .last.politicianDetailModel.page?.isVolunteered,
                      isEndorsed: politicianController.politicianDetailList.last
                          .politicianDetailModel.page?.user?.isEndorsed,
                      isLiked: politicianController.politicianDetailList.last
                                  .politicianDetailModel.page?.isLiked ==
                              true
                          ? 1
                          : 0,
                      endorseOnTap: politicianController
                                  .politicianDetailList
                                  .last
                                  .politicianDetailModel
                                  .page
                                  ?.user
                                  ?.isEndorsed ==
                              true
                          ? null
                          : () {
                              politicianController.goToEndorsementRoute();
                              Get.toNamed(routeEndorse);
                            },
                      followerOnTap: () {
                        try {
                          Get.find<FollowUnFollowDataController>()
                              .politicianFollowersCountOnTap(
                                  politicianController.politicianDetailList.last
                                      .politicianDetailModel.page!,
                                  isPrivate: !politicianController
                                      .politicianDetailList[index]
                                      .isPublicView);
                        } catch (e) {
                          log("exception ${e.toString()}");
                        }
                      },
                      likeOnTap: politicianController.politicianDetailList.last
                                  .politicianDetailModel.page?.isLiked ==
                              true
                          ? politicianController.unlikeButtonOnTap
                          : politicianController.likeButtonOnTap,
                      likesOnTap: () {
                        Get.find<LikeUnLikeDataController>()
                            .politicianLikesCountOnTap(
                                politicianController.politicianDetailList.last
                                    .politicianDetailModel.page!,
                                isPrivate: !politicianController
                                    .politicianDetailList[index].isPublicView);
                      },
                      endorsementOnTap: () {
                        Get.find<EndorsementsDataController>()
                            .politicianEndorsementsOnTap(
                                politicianController.politicianDetailList.last
                                    .politicianDetailModel.page!,
                                isPrivateView: !politicianController
                                    .politicianDetailList[index].isPublicView);
                      },
                      endorseByOnTap: () {
                        Get.find<EndorsementsDataController>()
                            .politicianEndorsedOnTap(
                                politicianController.politicianDetailList.last
                                    .politicianDetailModel.page!,
                                isPrivateView: !politicianController
                                    .politicianDetailList[index].isPublicView);
                      },
                      becomeVolunteerOnTap: () {
                        politicianController
                                    .politicianDetailList
                                    .last
                                    .politicianDetailModel
                                    .page
                                    ?.isVolunteered ==
                                true
                            ? politicianController.goToUpdateVolunteerDetails(
                                politicianController
                                    .politicianDetailList
                                    .last
                                    .politicianDetailModel
                                    .page!
                                    .volunteerModel!)
                            : politicianController.goToVolunteerRoute();
                      },
                      // editProfileOnTap: () {
                      //   //Get.toNamed(routeEditPoliticianProfile);
                      // },
                      removeCandidacyOnTap: politicianController
                                  .politicianDetailList
                                  .last
                                  .politicianDetailModel
                                  .candidacyDetails !=
                              null
                          ? () {
                              Util.deletePoliticianPage(
                                  AppTexts.removeCandidacy,
                                  AppTexts.removeCandidacyConfirmation, () {
                                Get.back();
                                politicianController
                                    .deletedCandidacyDetailsRequest(
                                        politicianController
                                            .politicianDetailList
                                            .last
                                            .politicianDetailModel
                                            .candidacyDetails!
                                            .id!);
                              });
                            }
                          : null,
                      volunteerOnTap: () {
                        Get.find<VolunteersDataController>()
                            .politicianVolunteersCountOnTap(
                                politicianController.politicianDetailList.last
                                    .politicianDetailModel.page!,
                                isPrivate: !politicianController
                                    .politicianDetailList[index].isPublicView);
                      },
                      isOfficial: politicianController.politicianDetailList.last
                                  .politicianDetailModel.page?.isOfficial ==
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
                                        isPrivate: !politicianController
                                            .politicianDetailList[index]
                                            .isPublicView);
                              },
                              child: const PoliticianDetails()),
                          RefreshIndicator(
                            onRefresh: () async {
                              politicianController.refreshThePoliticianProfile(
                                  isPrivate: !politicianController
                                      .politicianDetailList[index]
                                      .isPublicView);
                            },
                            child: Container(
                                color: AppColors.generalBG1,
                                child: PoliticianTimeLine(
                                    fromProfile: !politicianController
                                        .politicianDetailList[index]
                                        .isPublicView)),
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
