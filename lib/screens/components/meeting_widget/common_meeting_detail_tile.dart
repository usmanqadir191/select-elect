import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/model/global/global_meeting_model.dart';
import 'package:select_elect/screens/components/meeting_widget/common_meeting_tile.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonMeetingDetailTile extends StatelessWidget {
  final GlobalMeetingModel meeting;

  const CommonMeetingDetailTile({super.key, required this.meeting});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return GestureDetector(
        onTap: () {
          if (meetingController.meetingDetails?.id != meeting.id) {
            meetingController.meetingDetails = null;
            meetingController.getMeetingDetails(meeting.id!);
          }
          Get.toNamed(routeMeetingDetail);
        },
        child: CommonMeetingTile(
            isOnline: meeting.meetingLink != null ? true : false,
            meetingTitle: "${meeting.meetingAgenda}",
            venue: meeting.meetingVenue?.address ?? "",
            meetingLink: meeting.meetingLink,
            dateOrTime: "${functionToFormatTheDate(meeting.date ?? "", [
                  "dd",
                  " ",
                  "M",
                  ", ",
                  "yyyy",
                  " – ",
                ])}${formatMeetingTime(meeting.startTime!)}",
            imageUrl: meeting.meetingHost?.profileImage ?? "",
            hostName:
                "${meeting.meetingHost?.firstName ?? ""} ${meeting.meetingHost?.lastName ?? ""}"),
      );
    });
  }
}
