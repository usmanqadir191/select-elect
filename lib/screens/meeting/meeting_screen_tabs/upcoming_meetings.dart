import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/meeting_widget/common_meeting_tile.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/job_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class UpcomingMeeting extends StatelessWidget {
  final bool isPrivate;
  const UpcomingMeeting({super.key, required this.isPrivate});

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
            if (meetingController.upComingMeetings == null)
              const Expanded(
                child: JobListViewShimmer(
                  totalItems: 5,
                ),
              )
            else if (meetingController.upComingMeetings!.isEmpty)
              Expanded(
                child: NoDataFound(
                  title: AppTexts.noUpComingMeetingsTitle,
                  titleSize: 14.sp,
                  subTitle: AppTexts.noMeetingsDescription,
                  showRefreshButton: true,
                  refreshOnTap: () async {
                    if (isPrivate == true) {
                      meetingController.upComingMeetings = null;
                      meetingController.update();
                      await meetingController.getMeetingListApi(
                          userId: Get.find<PartyController>()
                              .myPartyDetails
                              ?.page
                              ?.user
                              ?.id
                              .toString());
                    } else {
                      meetingController.pastMeetings = null;
                      meetingController.upComingMeetings = null;
                      meetingController.update();
                      await meetingController.getUserInvitedMeetingsListing();
                    }
                  },
                ),
              )
            else
              Expanded(
                child: ListView.builder(
                  itemCount: meetingController.upComingMeetings?.length,
                  physics: const ClampingScrollPhysics(),
                  controller: isPrivate == true
                      ? meetingController.meetingScrollController
                      : meetingController.invitedMeetingsScrollController,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (meetingController.meetingDetails?.id !=
                            meetingController.upComingMeetings![index].id) {
                          meetingController.meetingDetails = null;
                          meetingController
                              .getMeetingDetails(meetingController.upComingMeetings![index].id!);
                        }
                        Get.toNamed(routeMeetingDetail);
                      },
                      child: CommonMeetingTile(
                          isOnline: meetingController.upComingMeetings?[index].meetingLink != null
                              ? true
                              : false,
                          meetingTitle:
                              "${meetingController.upComingMeetings?[index].meetingAgenda}",
                          venue: meetingController.upComingMeetings?[index].meetingVenue?.address ??
                              "",
                          meetingLink: meetingController.upComingMeetings?[index].meetingLink,
                          dateOrTime:
                              "${functionToFormatTheDate(meetingController.upComingMeetings?[index].createdAt ?? "", [
                                "dd",
                                " ",
                                "M",
                                ", ",
                                "yyyy",
                                " – ",
                              ])}${formatMeetingTime(meetingController.upComingMeetings![index].startTime!)}",
                          imageUrl: meetingController
                                  .upComingMeetings?[index].meetingHost?.profileImage ??
                              "",
                          hostName:
                              "${meetingController.upComingMeetings?[index].meetingHost?.firstName ?? ""} ${meetingController.upComingMeetings?[index].meetingHost?.lastName ?? ""}"),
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
