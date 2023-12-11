import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/screens/components/meeting_widget/common_meeting_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class UpcomingMeeting extends StatelessWidget {
  const UpcomingMeeting({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          WidgetSpacer(
            height: 16.h,
          ),
          if (meetingController.globalMeetingList != null &&
              meetingController.globalMeetingList!.isNotEmpty)
            ListView.builder(
              itemCount: meetingController.globalMeetingList?.length,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemBuilder: (context, index) {
                return CommonMeetingTile(
                    isOnline:
                        meetingController.globalMeetingList?[index].meetingLink != null
                            ? true
                            : false,
                    meetingTitle:
                        "${meetingController.globalMeetingList?[index].meetingAgenda}",
                    venue: "",
                    meetingLink: meetingController.globalMeetingList?[index].meetingLink,
                    dateOrTime:
                        "${functionToFormatTheDate(meetingController.globalMeetingList?[index].createdAt ?? "", [
                          "dd",
                          " ",
                          "M",
                          ", ",
                          "yyyy",
                          " – ",
                          "hh",
                          ":",
                          "m",
                          " ",
                          "am",
                        ])}",
                    imageUrl: "",
                    hostName: "Host Name");
              },
            )
        ],
      );
    });
  }
}
