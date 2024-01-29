import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_tabbar/coomon_tabbar.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/meeting/detail_tabs/detail_screen_tab.dart';
import 'package:select_elect/screens/meeting/detail_tabs/meeting_invitees.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class MeetingDetailScreen extends StatelessWidget {
  const MeetingDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            centerTitle: false,
            title: AppTexts.meetings,
            actions: Get.find<MeetingController>().meetingDetails?.createdBy ==
                    Get.find<UserController>().userModel.value.id
                ? [
                    // CommonIconButton( ///TODO => hiding invite button for meetings right now
                    //   onTap: () {
                    //     //   Get.toNamed(routeCreateMeeting);
                    //   },
                    //   svg: AppAssets.addUserSvg,
                    //   showBorder: false,
                    //   iconColor: AppColors.generalPrimary,
                    //   padding: EdgeInsets.symmetric(horizontal: 0.w),
                    // ),
                    CommonPopUpMenuButton(
                      items: meetingController
                          .meetingPopUpMenuButton(meetingController.meetingDetails!),
                      onSelected: (value) async {
                        if (value == 0 && meetingController.meetingDetails?.meetingId != null) {
                          if (isExpired(meetingController.meetingDetails?.date,
                              meetingController.meetingDetails?.endTime)) {
                            Util.deletePoliticianPage(
                                AppTexts.deleteMeeting, AppTexts.areYouSureYouWantToDelete, () {
                              Get.back();
                              meetingController
                                  .deleteMeetingRequest(meetingController.meetingDetails!.id!);
                            });
                          } else {
                            meetingController
                                .dataAssignmentToUpdateMeeting(meetingController.meetingDetails!);
                          }
                        } else if (value == 1 &&
                            meetingController.meetingDetails?.meetingId != null) {
                          Util.deletePoliticianPage(
                              AppTexts.deleteMeeting, AppTexts.areYouSureYouWantToDelete, () {
                            Get.back();
                            meetingController
                                .deleteMeetingRequest(meetingController.meetingDetails!.id!);
                          });
                        }
                      },
                    )
                  ]
                : []),
        body: DefaultTabController(
          length: 2,
          child: Column(
            children: [
              commonTabBar(meetingDetailTab,
                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h)),
              Expanded(
                child: Container(
                  color: AppColors.background,
                  child: const TabBarView(
                    children: [
                      DetailScreenTab(),
                      MeetingDetailInvitees(),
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
