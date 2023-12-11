import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/meeting/meeting_screen_tabs/manage_meeting.dart';
import 'package:select_elect/screens/meeting/meeting_screen_tabs/upcoming_meeting.dart';
import 'package:select_elect/utils/extra_function.dart';

class MeetingScreen extends StatelessWidget {
  const MeetingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar:
          customAppBar(centerTitle: false, title: AppTexts.meetings, actions: [
        SvgPicture.asset(AppAssets.search),
        CommonIconButton(
          onTap: () {
            Get.toNamed(routeCreateMeeting);
          },
          svg: AppAssets.add,
          showBorder: false,
          iconColor: AppColors.generalPrimary,
          padding: EdgeInsets.symmetric(horizontal: 16.w),
        )
      ]),
      body: DefaultTabController(
        length: 3,
        child: Column(
          children: [
            commonTabBar(meetingTabs,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
            Expanded(
              child: Container(
                color: AppColors.background,
                child: TabBarView(
                  children: [
                    const ManageMeeting(),
                    const UpcomingMeeting(),
                    Container(),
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
