import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/home_politician_profile/politician_profile/profile_state/profile_state_followers.dart';
import 'package:select_elect/screens/user_profile/components/user_profile_state_endorsed.dart';
import 'package:select_elect/screens/user_profile/components/user_volunteered_listing.dart';

import '../../../utils/extra_function.dart';

class MyInfoScreen extends StatelessWidget {
  const MyInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return WillPopScope(
      onWillPop: () async {
        Get.delete<StatesController>();
        return true;
      },
      child: GetBuilder<UserController>(builder: (userController) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              showBackButton: true,
              title: AppTexts.myInfo,
              centerTitle: false,
              onLeadingTap: () {
                Get.back();
                Get.delete<StatesController>();
              }),
          body: GetBuilder<StatesController>(builder: (statesController) {
            return DefaultTabController(
              length: 3,
              child: Column(
                children: [
                  commonTabBar(myInfoTabs,
                      isScrollable: true,
                      padding:
                          EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                      controller: userController.timelineInfoTabController),
                  Expanded(
                    child: Container(
                      color: AppColors.background,
                      child: TabBarView(
                        controller: userController.timelineInfoTabController,
                        children: const [
                          ProfileStateFollowers(
                            isFollowers: true,
                          ),
                          ProfileStateFollowers(
                            isFollowers: false,
                          ),
                          UserProfileStateEndorsed(),
                          UserProfileStateVolunteered()
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            );
          }),
        );
      }),
    );
  }
}
