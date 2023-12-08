import 'dart:math' as math;

import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/campaign_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/campaign/view_campaign/campaign_drawer.dart';
import 'package:select_elect/screens/campaign/view_campaign/campaign_stats.dart';
import 'package:select_elect/screens/campaign/view_campaign/campain_detail_tab.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_image.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ViewCampaignScreen extends StatelessWidget {
  final bool? isPrivateView;
  const ViewCampaignScreen({super.key, this.isPrivateView});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CampaignController>(builder: (campaignController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
          title: "",
          centerTitle: false,
          actions: [
            const CampaignDrawer(),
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
                  // Uri? profileUrl = await generateDynamicLinkForPageProfile(
                  //     politicianController.politicianDetail!.id!, PageTypeEnums.Politician);
                  // await shareIndent(
                  //     politicianController.politicianDetail!.page!.displayName!,
                  //     "${profileUrl?.toString()}");
                } else if (value == 1) {
                  // Uri? profileUrl = await generateDynamicLinkForPageProfile(
                  //     politicianController.politicianDetail!.id!, PageTypeEnums.Politician);
                  FlutterClipboard.copy("abc").then((value) {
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
        body: DefaultTabController(
            length: 2,
            child: NestedScrollView(
              controller: campaignController.scrollController,
              floatHeaderSlivers: false,
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  SliverToBoxAdapter(
                    child: PoliticianProfileImage(
                      coverImage: "",
                      profile: "",
                      errorImage: splitFullNameToFirstAndLastName("Ab BC"),
                      profilePicOnTap: () {},
                      coverPicOnTap: () {},
                      isPublicView: !(isPrivateView!),
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: WidgetSpacer(
                      height: 7.h,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: CampaignStats(
                      isPolitician: true,
                      isPrivateView: false,
                      partyName: "Democrate",
                      politicianName: "Kevin Campaign",
                      state: "Alabama",
                      positionDate: "(Jan 20, 2021 – Present)",
                      followers: "2",
                      endorsedCount: "0",
                      endorsements: "0",
                      likes: "0",
                      volunteers: "0",
                      followOnTap: () {},
                      isFollowed: 0,
                      isVolunteered: false,
                      isEndorsed: false,
                      isLiked: 0,
                      endorseOnTap: () {},
                      followerOnTap: () {},
                      likeOnTap: () {},
                      likesOnTap: () {},
                      endorsementOnTap: () {},
                      endorseByOnTap: () {},
                      becomeVolunteerOnTap: () {},
                      editProfileOnTap: () {
                        Get.toNamed(routeEditPoliticianProfile);
                      },
                      removeCandidacyOnTap: null,
                      volunteerOnTap: () {
                        // Get.find<VolunteersDataController>()
                        //     .politicianVolunteersCountOnTap(
                        // politicianController
                        //     .politicianDetail!.page!,
                        // isPrivate: isPrivateView);
                      },
                      isOfficial: false,
                      position: 'President of the United States',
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
                        children: [const CampaignDetailTab(), Container()],
                      ),
                    ),
                  ],
                ),
              ),
            )),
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
