import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_endorsement.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_followers.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_likes.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_volunteer.dart';
import 'package:select_elect/screens/user_profile/components/user_profile_state_endorsed.dart';
import 'package:select_elect/utils/extra_function.dart';

class PartyStates extends StatelessWidget {
  final String? title;
  final bool? isPrivateView;

  const PartyStates({super.key, this.isPrivateView = false, this.title});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            title:
                !isPrivateView! ? null : partyController.partyDetail?.page?.displayName,
            titleWidget: title == null
                ? RichText(
                    text: TextSpan(
                      text: AppTexts.endorsements,
                      style: AppTextStyle.headingH6,
                      children: <TextSpan>[
                        TextSpan(
                            text:
                                " (${Get.find<StatesController>().statisticsData.last.endorsementsCount})",
                            style: AppTextStyle.bodySmallRegular
                                .copyWith(color: AppColors.generalSecondary)),
                      ],
                    ),
                  )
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
                    commonTabBar(
                        partyController.isParty.isTrue
                            ? homePoliticianStatsTab
                            : organizationTab,
                        controller: partyController.tabController,
                        isScrollable: true,
                        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
                    Expanded(
                      child: TabBarView(
                        controller: partyController.tabController,
                        children: [
                          const ProfileStateFollowers(),
                          if (partyController.isParty.isTrue)
                            Padding(
                                padding: EdgeInsets.symmetric(horizontal: 16.w),
                                child: ProfileStateEndorsement(
                                  title: AppTexts.endorsements,
                                  isPrivateView: isPrivateView,
                                )),
                          Padding(
                              padding: EdgeInsets.symmetric(horizontal: 16.w),
                              child: const UserProfileStateEndorsed()),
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
