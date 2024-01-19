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

class PastMeetings extends StatelessWidget {
  final bool isPrivate;
  const PastMeetings({super.key, required this.isPrivate});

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
            if (meetingController.pastMeetings == null)
              const Expanded(
                child: JobListViewShimmer(
                  totalItems: 5,
                ),
              )
            else if (meetingController.pastMeetings!.isEmpty)
              Expanded(
                  child: NoDataFound(
                title: AppTexts.noPastMeetingsTitle,
                subTitle: AppTexts.noMeetingsDescription,
                showRefreshButton: true,
                refreshOnTap: () async {
                  if (isPrivate == true) {
                    meetingController.pastMeetings = null;
                    meetingController.upComingMeetings = null;
                    meetingController.update();
                    await meetingController.getMeetingListApi(
                        userId:
                            Get.find<PartyController>().myPartyDetails?.page?.user?.id.toString());
                  } else {
                    meetingController.pastMeetings = null;
                    meetingController.upComingMeetings = null;
                    meetingController.update();
                    await meetingController.getUserInvitedMeetingsListing();
                  }
                },
              ))
            else
              Expanded(
                child: ListView.builder(
                  itemCount: meetingController.pastMeetings?.length,
                  physics: const ClampingScrollPhysics(),
                  controller: isPrivate == true
                      ? meetingController.meetingScrollController
                      : meetingController.invitedMeetingsScrollController,
                  itemBuilder: (context, index) {
                    return GestureDetector(
                      onTap: () {
                        if (meetingController.meetingDetails?.id !=
                            meetingController.pastMeetings![index].id) {
                          meetingController.meetingDetails = null;
                          meetingController
                              .getMeetingDetails(meetingController.pastMeetings![index].id!);
                        }
                        Get.toNamed(routeMeetingDetail);
                      },
                      child: CommonMeetingTile(
                          isOnline: meetingController.pastMeetings?[index].meetingLink != null
                              ? true
                              : false,
                          meetingTitle: "${meetingController.pastMeetings?[index].meetingAgenda}",
                          venue: meetingController.pastMeetings?[index].meetingVenue?.address ?? "",
                          meetingLink: meetingController.pastMeetings?[index].meetingLink,
                          dateOrTime:
                              "${functionToFormatTheDate(meetingController.pastMeetings?[index].date ?? "", [
                                "dd",
                                " ",
                                "M",
                                ", ",
                                "yyyy",
                                " – ",
                              ])}${formatMeetingTime(meetingController.pastMeetings![index].startTime!)}",
                          imageUrl:
                              meetingController.pastMeetings?[index].meetingHost?.profileImage ??
                                  "",
                          hostName:
                              "${meetingController.pastMeetings?[index].meetingHost?.firstName ?? ""} ${meetingController.pastMeetings?[index].meetingHost?.lastName ?? ""}"),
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
