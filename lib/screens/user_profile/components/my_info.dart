import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/home/home_newsfeed/post_info_screen.dart';
import 'package:select_elect/screens/user_profile/components/user_profile_state_endorsed.dart';
import '../../../utils/extra_function.dart';

class MyInfoScreen extends StatelessWidget {
  const MyInfoScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserController>(builder: (userController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
          title: AppTexts.myInfo,
          // titleSpacing: 16.w,
          centerTitle: false,
        ),
        body: DefaultTabController(
          length: 3,
          child: Column(
            children: [
              TabBar(
                controller: userController.timelineInfoTabController,
                indicatorWeight: 2,
                isScrollable: false,
                indicatorColor: AppColors.secondary500,
                indicatorSize: TabBarIndicatorSize.tab,
                labelColor: AppColors.primary,
                unselectedLabelColor: AppColors.generalSecondary,
                labelPadding: EdgeInsets.symmetric(horizontal: 9.w),
                labelStyle: AppTextStyle.bodySmallMedium
                    .copyWith(color: AppColors.primary, fontSize: 14.sp),
                unselectedLabelStyle: AppTextStyle.bodyNormalRegular
                    .copyWith(color: AppColors.generalSecondary, fontSize: 14.sp),
                tabs: myInfoTabs,
              ),
              Expanded(
                child: Container(
                  color: AppColors.background,
                  padding: EdgeInsets.only(top: 16.h),
                  child: TabBarView(
                    controller: userController.timelineInfoTabController,
                    children: const [
                      LikedListing(),
                      UserProfileStateEndorsed(),
                      PostSharersListing()
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      );
    });
  }
}
