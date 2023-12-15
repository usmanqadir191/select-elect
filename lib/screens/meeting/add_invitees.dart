import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/controller/member_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/global_member_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/events/invite_followers_tab/followers_tab.dart';
import 'package:select_elect/screens/events/invite_followers_tab/invited_followers_tab.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddInvites extends StatelessWidget {
  const AddInvites({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(title: AppTexts.addInvites, centerTitle: false, actions: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
          child: MainButton(
              onTap: () async {
                if (Get.find<MemberController>().globalMemberList != null &&
                    Get.find<MemberController>().globalMemberList!.isNotEmpty) {
                  for (GlobalMemberModel member in Get.find<MemberController>().globalMemberList!) {
                    if (member.isSelectedForInvites == true) {
                      Get.find<MeetingController>().localCreateMeetingModel.value.invitationList =
                          [];
                      Get.find<MeetingController>()
                          .localCreateMeetingModel
                          .value
                          .invitationList
                          ?.add(member.id.toString());
                      Get.find<MeetingController>().update();
                      log("length--> ${Get.find<MeetingController>().localCreateMeetingModel.value.invitationList}");
                    }
                  }
                }
                if (Get.find<MemberController>().volunteersList != null &&
                    Get.find<MemberController>().volunteersList!.isNotEmpty) {
                  for (GlobalMemberModel member in Get.find<MemberController>().volunteersList!) {
                    if (member.isSelectedForInvites == true) {
                      Get.find<MeetingController>().localCreateMeetingModel.value.invitationList ??=
                          [];
                      Get.find<MeetingController>()
                          .localCreateMeetingModel
                          .value
                          .invitationList
                          ?.add(member.id.toString());
                      Get.find<MeetingController>().update();
                      log("length--> ${Get.find<MeetingController>().localCreateMeetingModel.value.invitationList}");
                    }
                  }
                }
                if (Get.find<MeetingController>().localCreateMeetingModel.value.invitationList !=
                        null &&
                    Get.find<MeetingController>()
                        .localCreateMeetingModel
                        .value
                        .invitationList!
                        .isNotEmpty) {
                  await Get.find<MeetingController>().createNewMeetingApi();
                }
              },
              padding: EdgeInsets.only(bottom: 3.h, left: 12.w, right: 12.w),
              textColor: AppColors.white,
              isActive: true,
              title: AppTexts.sendInvite),
        ),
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
