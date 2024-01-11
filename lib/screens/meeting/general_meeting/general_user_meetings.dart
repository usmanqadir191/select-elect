import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/meeting/meeting_screen_tabs/past_meetings.dart';
import 'package:select_elect/screens/meeting/meeting_screen_tabs/upcoming_meetings.dart';
import 'package:select_elect/utils/extra_function.dart';

class GeneralUserMeetings extends StatelessWidget {
  const GeneralUserMeetings({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(title: AppTexts.meetings, centerTitle: false),
        body: DefaultTabController(
          length: 2,
          child: Column(
            children: [
              commonTabBar(userMeetingsTabs,
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
              Expanded(
                child: Container(
                  color: AppColors.background,
                  child: const TabBarView(
                    children: [
                      UpcomingMeeting(
                        isPrivate: false,
                      ),
                      PastMeetings(
                        isPrivate: false,
                      ),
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
