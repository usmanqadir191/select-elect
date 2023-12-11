import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/screens/components/event_widgets/common_event_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class MyEvents extends StatelessWidget {
  const MyEvents({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      children: [
        WidgetSpacer(
          height: 16.h,
        ),
        ListView.builder(
          itemCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          padding: EdgeInsets.zero,
          itemBuilder: (context, index) {
            return GestureDetector(
              onTap: () {
                Get.toNamed(routeExploreEventDetail);
              },
              child: CommonEventWidget(
                eventImageHeight: 180.h,
                margin: EdgeInsets.only(bottom: 12.h),
                eventImageWidth: double.infinity,
                imageUrl: "",
                eventTitle: "Event Title",
                pageTitle: "DEMOCRATS",
                location: "Lawrence,Kansas",
                dateTime: "Starts 23 Oct at 12:00 PM",
                hostName: "Host Name",
                buttonWidth: double.infinity,
                hostImageUrl: "",
                isPrivate: true,
              ),
            );
          },
        ),
      ],
    );
  }
}
