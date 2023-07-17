import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_endorsement.dart';

class PoliticianProfileStatesUser extends StatelessWidget {
  const PoliticianProfileStatesUser({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            titleWidget: RichText(
              text: TextSpan(
                text: AppTexts.endorsements,
                style: AppTextStyle.headingH6,
                children: <TextSpan>[
                  TextSpan(
                      text: ' (10)',
                      style: AppTextStyle.bodySmallRegular
                          .copyWith(color: AppColors.generalSecondary)),
                ],
              ),
            ),
            centerTitle: false),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: const Column(
            children: [
              ProfileStateEndorsement(),
              // commonTabBar(homePoliticianStatsTab,
              //     controller: homeController.tabController,
              //     isScrollable: true,
              //     padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
              // Expanded(
              //   child: TabBarView(
              //     controller: homeController.tabController,
              //     children: const [
              //       ProfileStateFollowers(),
              //       ProfileStateEndorsement(),
              //       ProfileStateLikes(),
              //       ProfileStateVolunteer(),
              //     ],
              //   ),
              // ),
            ],
          ),
        ),
      );
    });
  }
}
