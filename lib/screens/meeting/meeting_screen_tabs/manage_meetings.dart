import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/meeting_widget/common_meeting_tile.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/job_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class ManageMeeting extends StatelessWidget {
  const ManageMeeting({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            WidgetSpacer(
              height: 16.h,
            ),
            if (meetingController.globalMeetingList == null)
              const Expanded(
                child: JobListViewShimmer(
                  totalItems: 5,
                ),
              )
            else if (meetingController.globalMeetingList!.isEmpty)
              Expanded(
                child: NoDataFound(
                    title: AppTexts.noMeetingsYet,
                    titleSize: 14.sp,
                    subTitle: AppTexts.tapOnPlusButtonToCreateMeeting),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: meetingController.globalMeetingList?.length ?? 0,
                  physics: const ClampingScrollPhysics(),
                  controller: meetingController.meetingScrollController,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (meetingController.meetingDetails?.id !=
                            meetingController.globalMeetingList![index].id) {
                          meetingController.meetingDetails = null;
                          meetingController.getMeetingDetails(
                              meetingController.globalMeetingList![index].id!);
                        }
                        Get.toNamed(routeMeetingDetail);
                      },
                      child: CommonMeetingTile(
                          isOnline: meetingController
                                      .globalMeetingList![index].meetingLink ==
                                  null
                              ? false
                              : true,
                          meetingTitle: meetingController
                                  .globalMeetingList![index].meetingAgenda ??
                              "",
                          meetingLink: meetingController
                              .globalMeetingList![index].meetingLink,
                          venue: meetingController.globalMeetingList![index]
                                  .meetingVenue?.address ??
                              "",
                          dateOrTime:
                              "Starts ${functionToFormatTheDate(meetingController.globalMeetingList![index].date ?? "", [
                                "dd",
                                " ",
                                "M",
                              ])} at ${formatMeetingTime(meetingController.globalMeetingList![index].startTime ?? "00:00:00")}",
                          imageUrl: meetingController.globalMeetingList![index]
                                  .meetingHost?.profileImage ??
                              "",
                          hostName:
                              "${meetingController.globalMeetingList![index].meetingHost?.firstName ?? ""} ${meetingController.globalMeetingList![index].meetingHost?.lastName ?? ""}"),
                    );
                  },
                ),
              )
          ],
        ),
      );
    });
  }
}
