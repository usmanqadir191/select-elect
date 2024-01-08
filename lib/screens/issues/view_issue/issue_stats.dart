import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_followers.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_likes.dart';
import 'package:select_elect/screens/party/view_party/party_state_pages/party_follower.dart';
import 'package:select_elect/screens/party/view_party/party_state_pages/party_like.dart';
import 'package:select_elect/utils/extra_function.dart';

class IssueStats extends StatelessWidget {
  const IssueStats({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<IssuesController>(builder: (issueController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            title: issueController.issueDetailsList.last.issueDetails?.title ?? "",
            centerTitle: false),
        body: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Expanded(
              child: Column(
                children: [
                  commonTabBar(vendorTab,
                      controller: issueController.tabController,
                      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
                  Expanded(
                    child: TabBarView(
                      controller: issueController.tabController,
                      children: const [
                        ProfileStateFollowers(
                          isFollowers: true,
                        ),
                        ProfileStateLikes()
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
