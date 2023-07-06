import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_endorsement.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_followers.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_likes.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_volunteer.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticianProfileStatesUser extends StatelessWidget {
  const PoliticianProfileStatesUser({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(
          showBackButton: true, title: "Joseph R. Biden Info", centerTitle: false),
      body: DefaultTabController(
        length: 4,
        initialIndex: 0,
        child: Column(
          children: [
            TabBar(
              //controller: homeController.tabController,
              indicatorWeight: 1,
              isScrollable: false,
              indicatorColor: AppColors.secondary500,
              indicatorSize: TabBarIndicatorSize.tab,
              labelColor: AppColors.primary,
              unselectedLabelColor: AppColors.generalSecondary,
              labelPadding: EdgeInsets.symmetric(horizontal: 1.w),
              labelStyle: AppTextStyle.bodySmallMedium
                  .copyWith(color: AppColors.primary, fontSize: 14.sp),
              unselectedLabelStyle: AppTextStyle.bodyNormalRegular
                  .copyWith(color: AppColors.generalSecondary, fontSize: 14.sp),
              tabs: homePoliticianStatsTab,
            ),
            Expanded(
              child: Container(
                color: AppColors.background,
                padding: EdgeInsets.only(top: 16.h),
                child: const TabBarView(
                  children: [
                    ProfileStateFollowers(),
                    ProfileStateEndorsement(),
                    ProfileStateLikes(),
                    ProfileStateVolunteer(),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
