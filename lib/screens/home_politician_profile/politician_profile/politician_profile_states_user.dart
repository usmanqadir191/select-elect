import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_endorsement.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_followers.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_likes.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_volunteer.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticianProfileStatesUser extends StatelessWidget {
  const PoliticianProfileStatesUser({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true, title: "Joseph R. Biden Info", centerTitle: false),
        body: DefaultTabController(
          length: 4,
          child: Column(
            children: [
              commonTabBar(homePoliticianStatsTab,
                  controller: homeController.tabController,
                  isScrollable: true,
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
              Expanded(
                child: TabBarView(
                  controller: homeController.tabController,
                  children: const [
                    ProfileStateFollowers(),
                    ProfileStateEndorsement(),
                    ProfileStateLikes(),
                    ProfileStateVolunteer(),
                  ],
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
