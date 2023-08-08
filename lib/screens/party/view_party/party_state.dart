import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_endorsement.dart';
import 'package:select_elect/screens/party/view_party/party_state_pages/party_endorsements.dart';
import 'package:select_elect/screens/party/view_party/party_state_pages/party_follower.dart';
import 'package:select_elect/screens/party/view_party/party_state_pages/party_like.dart';
import 'package:select_elect/screens/party/view_party/party_state_pages/party_volunteer.dart';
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
            title: partyController.isParty.isTrue ? title : "New Organization Info",
            titleWidget: title == null
                ? RichText(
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
                          const PartyFollowers(),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: const PartyEndorsement(
                              isPrivateView: true,
                            ),
                          ),
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: const PartyEndorsement(
                              isPrivateView: true,
                              title: AppTexts.endorsed,
                            ),
                          ),
                          const PartyLikes(),
                          const PartyVolunteers(),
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
