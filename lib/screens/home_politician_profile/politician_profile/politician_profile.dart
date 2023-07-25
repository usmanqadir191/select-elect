import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_details.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_image.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_stats.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_timeline.dart';
import 'dart:math' as math;
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PoliticianProfile extends StatelessWidget {
  const PoliticianProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
          title: homeController.isProfileScroll.isTrue ? "Joseph R.Biden" : "",
          centerTitle: false,
          actions: [
            AppBarActionButton(
                onTap: () {
                  Get.toNamed(routeProfileCompare);
                  homeController.compareList.insert(0, "joe Biden");
                  homeController.updateBallotCompareIndexOne(0);
                  homeController.update();
                },
                backgroundColor: Colors.transparent,
                svg: AppAssets.compare),
            WidgetSpacer(
              width: 8.w,
            ),
            SvgPicture.asset(
              AppAssets.search,
            ),
            WidgetSpacer(
              width: 4.w,
            ),
            const CommonPopUpMenuButton(),
            WidgetSpacer(
              width: 8.w,
            ),
          ],
        ),
        body: DefaultTabController(
          length: 2,
          child: NestedScrollView(
            controller: homeController.scrollController,
            floatHeaderSlivers: true,
            headerSliverBuilder: (context, innerBoxIsScrolled) {
              return [
                const SliverToBoxAdapter(
                  child: PoliticianProfileImage(
                    coverImage: AppAssets.coverImage,
                    profile: AppAssets.candidate,
                  ),
                ),
                SliverToBoxAdapter(
                  child: WidgetSpacer(
                    height: 7.h,
                  ),
                ),
                SliverToBoxAdapter(
                  child: PoliticianStats(
                      partyName: "DEMOCRATS",
                      politicianName: "Joseph R. Biden",
                      position: "President of the United States",
                      positionDate: "(Jan 20, 2021 – Present)",
                      followers: "235k",
                      endorsements: "56",
                      likes: "1.5M",
                      volunteers: "1.2k",
                      followOnTap: () {
                        Util().createAccountToContinue();
                      },
                      endorseOnTap: () {
                        Get.toNamed(routeEndorse);
                      },
                      likeOnTap: () {},
                      becomeVolunteerOnTap: () {
                        //  Util().volunteeringDialog();
                        // Get.toNamed(routeBecomeVolunteer);
                        Get.toNamed(routeEditPoliticianProfile);
                      }),
                ),
                SliverPersistentHeader(
                  pinned: true,
                  floating: false,
                  delegate: _SliverAppBarDelegate(
                      maxHeight: 60.h,
                      minHeight: 60.h,
                      /*child: Container(
                      decoration: BoxDecoration(color: AppColors.white, boxShadow: [
                        BoxShadow(
                            color: AppColors.primary700.withOpacity(0.04),
                            offset: const Offset(0, 4),
                            blurRadius: 4,
                            spreadRadius: 0)
                      ]),
                      child: TabBar(
                        indicatorWeight: 2,
                        isScrollable: false,
                        indicatorColor: AppColors.secondary500,
                        indicatorSize: TabBarIndicatorSize.tab,
                        labelColor: AppColors.primary,
                        unselectedLabelColor: AppColors.generalSecondary,
                        labelPadding:
                            EdgeInsets.symmetric(horizontal: 9.w, vertical: 8.h),
                        labelStyle: AppTextStyle.bodySmallMedium
                            .copyWith(color: AppColors.primary, fontSize: 14.sp),
                        unselectedLabelStyle: AppTextStyle.bodySmallRegular
                            .copyWith(color: AppColors.generalSecondary, fontSize: 14.sp),
                        tabs: homePoliticianProfile,
                      ),
                    ),*/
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
                        const PoliticianDetails(),
                        Container(
                            color: AppColors.generalBG1,
                            child: const PoliticianTimeLine()),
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
