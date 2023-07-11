import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_image.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_timeline.dart';
import 'package:select_elect/screens/user_profile/components/user_states.dart';
import 'package:select_elect/screens/user_profile/components/user_timeline.dart';
import 'dart:math' as math;

import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

import 'components/user_media.dart';

class UserProfile extends StatelessWidget {
  const UserProfile({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserController>(builder: (userController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
            showBackButton: true,
            title: userController.isProfileScroll.isTrue
                ? "Cory Skinner"
                : AppTexts.myProfile,
            centerTitle: false,
            actions: [
              AppBarActionButton(
                  onTap: () {
                    ///TODO of search from user profile
                  },
                  svg: AppAssets.search),
              WidgetSpacer(
                width: 4.w,
              ),
              const CommonPopUpMenuButton(
                items: [
                  [AppTexts.shares, AppAssets.share],
                  [AppTexts.copyText, AppAssets.copy]
                ],
              ),
              WidgetSpacer(
                width: 16.w,
              ),
            ],
          ),
          body: DefaultTabController(
            length: 2,
            child: NestedScrollView(
              controller: userController.scrollController,
              floatHeaderSlivers: true,
              headerSliverBuilder: (context, innerBoxIsScrolled) {
                return [
                  const SliverToBoxAdapter(
                    child: PoliticianProfileImage(
                      coverImage: AppAssets.coverImage,
                      profile: AppAssets.candidate,
                      fromUserProfile: true,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: WidgetSpacer(
                      height: 8.h,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: UserStates(
                        politicianName: "Cory Skinner",
                        position: "DEMOCRATS",
                        following: "235k",
                        endorsed: "56",
                        volunteered: "1.5M",
                        followingOnTap: () {
                          Util().createAccountToContinue();
                        },
                        endorsedOnTap: () {
                          Get.toNamed(routeEndorse);
                        },
                        volunteeredOnTap: () {
                          //  Util().volunteeringDialog();
                          Get.toNamed(routeBecomeVolunteer);
                        }),
                  ),
                  SliverPersistentHeader(
                    pinned: true,
                    floating: false,
                    delegate: _SliverAppBarDelegate(
                      maxHeight: 54.h,
                      minHeight: 54.h,
                      child: Container(
                        decoration:
                        BoxDecoration(color: AppColors.white, boxShadow: [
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
                          labelPadding: EdgeInsets.symmetric(horizontal: 9.w),
                          labelStyle: AppTextStyle.bodySmallMedium.copyWith(
                              color: AppColors.primary, fontSize: 14.sp),
                          unselectedLabelStyle: AppTextStyle.bodySmallRegular
                              .copyWith(
                              color: AppColors.generalSecondary,
                              fontSize: 15.sp),
                          tabs: userProfileTabs,
                        ),
                      ),
                    ),
                  ),
                ];
              },
              body: Container(
                color: AppColors.background,
                child: const TabBarView(
                  // controller: _tabController,
                  children: [
                    UserTimeLine(),
                    UserMedia(),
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
  Widget build(BuildContext context, double shrinkOffset,
      bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
