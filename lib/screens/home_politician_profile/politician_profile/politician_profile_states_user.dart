import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_endorsement.dart';
import 'package:select_elect/utils/extra_function.dart';

import 'profile_state/profile_state_followers.dart';
import 'profile_state/profile_state_likes.dart';
import 'profile_state/profile_state_volunteer.dart';

class PoliticianProfileStatesUser extends StatelessWidget {
  final String? title;
  final bool? isPrivateView;

  const PoliticianProfileStatesUser({super.key, this.isPrivateView = false, this.title});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            title: !isPrivateView! ? null : title,
            titleWidget: title == null || !isPrivateView!
                ? GetBuilder<StatesController>(builder: (statesController) {
                    return RichText(
                      text: TextSpan(
                        text: AppTexts.endorsements,
                        style: AppTextStyle.headingH6,
                        children: <TextSpan>[
                          TextSpan(
                              text:
                                  ' (${statesController.statisticsData.last.endorsements?.length ?? 0})',
                              style: AppTextStyle.bodySmallRegular
                                  .copyWith(color: AppColors.generalSecondary)),
                        ],
                      ),
                    );
                  })
                : null,
            centerTitle: false),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (!isPrivateView!)
              Expanded(
                  child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: const ProfileStateEndorsement(
                  isPrivateView: false,
                ),
              ))
            else
              Expanded(
                child: Column(
                  children: [
                    commonTabBar(homePoliticianStatsTab,
                        controller: homeController.tabController,
                        isScrollable: true,
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
                    Expanded(
                      child: TabBarView(
                        controller: homeController.tabController,
                        children: [
                          const ProfileStateFollowers(),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: const ProfileStateEndorsement(
                              isPrivateView: true,
                            ),
                          ),
                          // Padding(
                          //   padding: EdgeInsets.symmetric(horizontal: 16.w),
                          //   child: const ProfileStateEndorsement(
                          //     isPrivateView: true,
                          //     title: AppTexts.endorsed,
                          //   ),
                          // ),
                          const ProfileStateLikes(),
                          const ProfileStateVolunteer(
                            isFromDrawer: false,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              )
          ],
        ),
      );
    });
  }
}
