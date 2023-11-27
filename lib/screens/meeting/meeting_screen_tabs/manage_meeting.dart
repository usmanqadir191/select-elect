import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/screens/components/meeting_widget/common_meeting_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ManageMeeting extends StatelessWidget {
  const ManageMeeting({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      children: [
        WidgetSpacer(
          height: 16.h,
        ),
        ListView.builder(
          itemCount: 3,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Get.toNamed(routeMeetingDetail);
              },
              child: const CommonMeetingTile(
                  isOnline: false,
                  meetingTitle: "Meeting Title",
                  venue: "Lawrence, Kansas",
                  dateOrTime: "23 Oct at 12:00 PM – 1:00 AM",
                  imageUrl: "",
                  hostName: "Host Name"),
            );
          },
        )
      ],
    );
  }
}
