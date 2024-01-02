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
import 'package:select_elect/controller/local_data_Controllers/endorsements_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/follow_unfollow_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/like_unlike_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/volunteers_data_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/local_report_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/shimmer/profile_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_image.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_stats.dart';
import 'package:select_elect/screens/organization/organization_states.dart';
import 'package:select_elect/screens/party/party_drawer.dart';
import 'package:select_elect/screens/party/view_party/party_timeline.dart';
import 'package:select_elect/screens/party/view_party/view_party_detail_tab.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ViewPartyScreen extends StatelessWidget {
  final bool? isPrivateView;

  const ViewPartyScreen({super.key, this.isPrivateView});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
          title: partyController.isProfileScroll.isTrue
              ? partyController.partyDetail?.name ?? ""
              : "",
          centerTitle: false,
          scrollUnderElevation: 0.0,
          actions: [
            if (isPrivateView == true)
              PartyDrawer(
                isPrivate: isPrivateView,
              ),
            // CommonIconButton(
            //   svg: AppAssets.search,
            //   onTap: () {
            //     Get.toNamed(routeSearch);
            //   },
            //   showBorder: false,
            //   padding: EdgeInsets.symmetric(horizontal: 6.w),
            // ),
            CommonPopUpMenuButton(
              items: isPrivateView!
                  ? [
                      [AppTexts.share, AppAssets.share1],
                      [AppTexts.copyLink, AppAssets.copyLinkWhite],
                      [AppTexts.editProfile, AppAssets.editPencilWhite]
                    ]
                  : [
                      [AppTexts.share, AppAssets.share1],
                      [AppTexts.copyLink, AppAssets.copyLinkWhite],
                      [AppTexts.block, AppAssets.blockSvgBlack],
                      [AppTexts.report, AppAssets.reportWhiteSvg]
                    ],
              onSelected: (value) async {
                if (value == 0) {
                  await shareIndent(
                      partyController.partyDetail?.name ?? "", "text");
                } else if (value == 1) {
                  FlutterClipboard.copy(partyController.partyDetail?.name ?? "")
                      .then((value) {
                    Util.showToast("Copied");
                  });
                } else if (value == 2) {
                  if (isPrivateView!) {
                    if (partyController.isParty.isTrue) {
                      Get.toNamed(routeEditPartyProfile);
                    } else {
                      partyController.updateIsParty(false);
                      Get.toNamed(routeEditPartyProfile);
                    }
                  } else {
                    Util().blockUserPageDialog(
                        partyController.partyDetail!.page!.user!,
                        Get.find<UserController>().userModel.value.id!);
                  }
                } else {
                  Get.back();
                  Get.find<CommonApiController>().localReportModel =
                      LocalReportModel();
                  Get.find<CommonApiController>()
                          .localReportModel
                          ?.reportableId =
                      partyController.partyDetail!.page!.user!.id!;
                  Get.find<CommonApiController>()
                      .localReportModel
                      ?.reportableType = ReportTypeEnums.User.name;
                  Get.toNamed(routeReport);
                  Get.toNamed(routeReport, arguments: {
                    "reportFrom": partyController.isParty.isTrue
                        ? AppTexts.party
                        : AppTexts.organization
                  });
                }
              },
            ),
            WidgetSpacer(
              width: 8.w,
            ),
          ],
        ),
        body: partyController.partyDetail == null
            ? const Center(child: ProfileShimmer())
            : partyController.partyDetail?.name == null
                ? const Center(
                    child: ProfileShimmer(
                    showDataNotFound: true,
                  ))
                : DefaultTabController(
                    length: 2,
                    child: NestedScrollView(
                      controller: partyController.partyProfileScrollController,
                      floatHeaderSlivers: false,
                      headerSliverBuilder: (context, innerBoxIsScrolled) {
                        return [
                          // if (partyController.partyDetail?.page?.status == "non_verified" &&
                          //     isPrivateView!)
                          //   SliverToBoxAdapter(
                          //     child: Container(
                          //       color: AppColors.primary100,
                          //       padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                          //       child: Row(
                          //         children: [
                          //           SvgPicture.asset(AppAssets.info),
                          //           WidgetSpacer(
                          //             width: 12.w,
                          //           ),
                          //           Text(
                          //             AppTexts.thisProfileUnderReview,
                          //             style: AppTextStyle.bodyNormalBold
                          //                 .copyWith(color: AppColors.primary),
                          //           ),
                          //         ],
                          //       ),
                          //     ),
                          //   ),
                          SliverToBoxAdapter(
                            child: PoliticianProfileImage(
                                coverImage: partyController
                                    .partyDetail?.page?.bannerImage,
                                profile: partyController
                                    .partyDetail?.page?.profileImage,
                                errorImage: splitFullNameToFirstAndLastName(
                                    partyController.partyDetail?.name ?? ""),
                                isPublicView: !(isPrivateView ?? false),
                                profilePicOnTap: () {
                                  partyController.pickProfilePicture(
                                      partyController.isParty.isTrue
                                          ? PageTypeEnums.Political_Party.name
                                              .replaceAll("_", " ")
                                          : PageTypeEnums.Organization.name);
                                },
                                coverPicOnTap: () {
                                  partyController.pickCoverPicture(
                                      partyController.isParty.isTrue
                                          ? PageTypeEnums.Political_Party.name
                                              .replaceAll("_", " ")
                                          : PageTypeEnums.Organization.name);
                                }),
                          ),
                          SliverToBoxAdapter(
                            child: WidgetSpacer(
                              height: 7.h,
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: partyController.isParty.isTrue
                                ? PoliticianStats(
                                    partyName: Get.find<AppConfigController>()
                                        .getPartyNameFromId(partyController
                                                .partyDetail
                                                ?.page
                                                ?.partyAffiliationId ??
                                            0),
                                    politicianName: partyController
                                            .partyDetail?.page?.displayName ??
                                        "",
                                    // position: "${partyController.partyDetail?.level?.name}",
                                    positionDate: "",
                                    followers:
                                        "${partyController.partyDetail?.page?.user?.followersCount}",
                                    endorsements:
                                        "${partyController.partyDetail?.page?.user?.endorsementCount}",
                                    endorsedCount:
                                        "${partyController.partyDetail?.page?.user?.endorsedCount ?? 0}",
                                    likes:
                                        "${partyController.partyDetail?.page?.likesCount}",
                                    isLiked: partyController
                                                .partyDetail?.page?.isLiked ==
                                            true
                                        ? 1
                                        : 0,
                                    isPosition: false,
                                    isPolitician: false,
                                    isVolunteered: partyController
                                        .partyDetail?.page?.isVolunteered,
                                    volunteers:
                                        "${partyController.partyDetail?.page?.volunteersCount}",
                                    isPrivateView: isPrivateView,
                                    // state: partyController.partyDetail?.state?.state,
                                    // county: partyController.partyDetail?.county?.countyName,
                                    followerOnTap: () {
                                      Get.find<FollowUnFollowDataController>()
                                          .partyOrganizationFollowersCountOnTap(
                                              partyController
                                                  .partyDetail!.page!,
                                              isPrivate: isPrivateView!);
                                    },
                                    endorseByOnTap: () {
                                      Get.find<EndorsementsDataController>()
                                          .partyOrganizationEndorsedCountOnTap(
                                              partyController
                                                  .partyDetail!.page!,
                                              isPrivate: isPrivateView);
                                    },
                                    endorsementOnTap: () {
                                      Get.find<EndorsementsDataController>()
                                          .partyEndorsementsCountOnTap(
                                              partyController
                                                  .partyDetail!.page!,
                                              isPrivateView: isPrivateView);
                                    },
                                    likesOnTap: () {
                                      Get.find<LikeUnLikeDataController>()
                                          .partyOrgaLikesCountOnTap(
                                              partyController
                                                  .partyDetail!.page!,
                                              isPrivateView: isPrivateView);
                                    },
                                    volunteerOnTap: () {
                                      Get.find<VolunteersDataController>()
                                          .partyOrganizationVolunteersCountOnTap(
                                              partyController
                                                  .partyDetail!.page!,
                                              isPrivateView: isPrivateView,
                                              isFromDrawer: false);
                                    },
                                    isFollowed: partyController.partyDetail
                                                ?.page?.user?.isFollowed ==
                                            true
                                        ? 1
                                        : 0,
                                    isEndorsed: partyController.partyDetail
                                            ?.page?.user?.isEndorsed ??
                                        false,
                                    followOnTap: () {
                                      UserGlobal user = partyController
                                          .partyDetail!.page!.user!;
                                      user.page =
                                          partyController.partyDetail!.page!;
                                      followUnFollowDataController
                                          .followUnFollowOnTap(user,
                                              FollowablePlaces.partyDetails,
                                              pageType:
                                                  PageTypeEnums.Political_Party,
                                              isGeneralSearch: false);
                                    },
                                    endorseOnTap: partyController.partyDetail
                                                ?.page?.user?.isEndorsed ==
                                            true
                                        ? null
                                        : () {
                                            partyController
                                                .goToEndorsementRoute(
                                                    PageTypeEnums
                                                        .Political_Party);
                                          },
                                    likeOnTap: partyController
                                                .partyDetail?.page?.isLiked ==
                                            true
                                        ? partyController.unlikeButtonOnTap
                                        : partyController.likeButtonOnTap,
                                    becomeVolunteerOnTap: () {
                                      partyController.goToVolunteerRoute(
                                          PageTypeEnums.Political_Party);
                                    },
                                    // editProfileOnTap: () {
                                    //   Get.toNamed(routeEditPartyProfile);
                                    // },
                                  )
                                : OrganizationStats(
                                    partyName: Get.find<AppConfigController>()
                                        .getPartyNameFromId(partyController
                                                .partyDetail
                                                ?.page
                                                ?.partyAffiliationId ??
                                            0),
                                    politicianName:
                                        partyController.partyDetail?.name ?? "",
                                    followers:
                                        "${partyController.partyDetail?.page?.user?.followersCount}",
                                    endorsements:
                                        "${partyController.partyDetail?.page?.user?.endorsedCount ?? 0}",
                                    likes:
                                        "${partyController.partyDetail?.page?.likesCount}",
                                    volunteers:
                                        "${partyController.partyDetail?.page?.volunteersCount}",

                                    isPrivateView: isPrivateView,
                                    isLiked: partyController
                                        .partyDetail?.page?.isLiked,
                                    isFollowed: partyController
                                        .partyDetail?.page?.user?.isFollowed,
                                    isEndorsed: partyController.partyDetail
                                            ?.page?.user?.isEndorsed ??
                                        false,
                                    isVolunteered: partyController
                                        .partyDetail?.page?.isVolunteered,
                                    likesOnTap: () {
                                      Get.find<LikeUnLikeDataController>()
                                          .partyOrgaLikesCountOnTap(
                                              partyController
                                                  .partyDetail!.page!,
                                              isPrivateView: isPrivateView);
                                    },
                                    followOnTap: () {
                                      UserGlobal user = partyController
                                          .partyDetail!.page!.user!;
                                      user.page =
                                          partyController.partyDetail!.page!;
                                      followUnFollowDataController
                                          .followUnFollowOnTap(
                                              user,
                                              FollowablePlaces
                                                  .organizationDetails,
                                              pageType:
                                                  PageTypeEnums.Organization,
                                              isGeneralSearch: false);
                                    },
                                    endorseOnTap: partyController.partyDetail
                                                ?.page?.user?.isEndorsed ==
                                            true
                                        ? null
                                        : () {
                                            partyController
                                                .goToEndorsementRoute(
                                                    PageTypeEnums.Organization);
                                          },
                                    likeOnTap: partyController
                                                .partyDetail?.page?.isLiked ==
                                            true
                                        ? partyController.unlikeButtonOnTap
                                        : partyController.likeButtonOnTap,
                                    followerOnTap: () {
                                      Get.find<FollowUnFollowDataController>()
                                          .partyOrganizationFollowersCountOnTap(
                                              partyController
                                                  .partyDetail!.page!,
                                              isPrivate: isPrivateView!);
                                    },
                                    endorsedOnTap: () {
                                      Get.find<EndorsementsDataController>()
                                          .partyOrganizationEndorsedCountOnTap(
                                              partyController
                                                  .partyDetail!.page!,
                                              isPrivate: isPrivateView);
                                    },
                                    volunteerOnTap: () {
                                      Get.find<VolunteersDataController>()
                                          .partyOrganizationVolunteersCountOnTap(
                                              partyController
                                                  .partyDetail!.page!,
                                              isPrivateView: isPrivateView);
                                    },
                                    becomeVolunteerOnTap: () {
                                      partyController.goToVolunteerRoute(
                                          PageTypeEnums.Organization);
                                    },
                                    // editProfileOnTap: () {
                                    //   partyController.updateIsParty(false);
                                    //   Get.toNamed(routeEditPartyProfile);
                                    // }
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
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: TabBarView(
                                children: [
                                  RefreshIndicator(
                                      onRefresh: () async {
                                        if (partyController.isParty.isTrue) {
                                          partyController
                                              .refreshThePartyProfile(
                                            isPrivate: isPrivateView,
                                          );
                                        } else {
                                          partyController
                                              .refreshTheOrganizationProfile(
                                            isPrivate: isPrivateView,
                                          );
                                        }
                                      },
                                      child: const ViewPartyDetailTab()),
                                  RefreshIndicator(
                                    onRefresh: () async {
                                      partyController
                                          .getPartyOrgTimelineListing(
                                              partyController
                                                  .partyDetail!.page!.user!.id!,
                                              isPrivate: isPrivateView);
                                    },
                                    child: Container(
                                        color: AppColors.generalBG1,
                                        child: PartyTimeLine(
                                          fromProfile:
                                              isPrivateView! ? true : false,
                                          isPrivateView: isPrivateView,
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
