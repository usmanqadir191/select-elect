import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/events/invite_followers_tab/followers_tab.dart';
import 'package:select_elect/screens/events/invite_followers_tab/invited_followers_tab.dart';
import 'package:select_elect/utils/extra_function.dart';

class InviteFollowersToEvent extends StatelessWidget {
  const InviteFollowersToEvent({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(
          title: AppTexts.addInvites,
          onLeadingTap: () {
            Get.back();
            Get.find<EventController>().invitedFollowers = [];
            Get.find<EventController>().selectAll.value = false;
            Get.find<EventController>().update();
          },
          centerTitle: false,
          actions: [
            GetBuilder<EventController>(builder: (eventController) {
              log("${eventController.invitedFollowers}");
              return Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                child: MainButton(
                    onTap: () async {
                      eventController.addMembersToEvent(
                          eventController.eventsDetails.last.eventDetails!.id!,
                          eventController.invitedFollowers.map((e) => e.id!).toList());
                    },
                    padding: EdgeInsets.only(bottom: 3.h, left: 12.w, right: 12.w),
                    textColor: AppColors.white,
                    isActive: eventController.invitedFollowers.isNotEmpty,
                    title: AppTexts.sendInvite),
              );
            }),
          ]),
      body: DefaultTabController(
        length: 2,
        child: Column(
          children: [
            commonTabBar(meetingInviteesTabs,
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
            Expanded(
              child: Container(
                color: AppColors.background,
                child: const TabBarView(
                  children: [
                    FollowersListingTab(),
                    InvitedFollowersTab(),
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
