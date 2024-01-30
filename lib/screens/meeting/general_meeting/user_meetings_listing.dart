import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/meeting_widget/common_meeting_detail_tile.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/job_shimmer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class UserMeetingListing extends StatelessWidget {
  final bool isPast;

  const UserMeetingListing({super.key, required this.isPast});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(children: [
            if (meetingController.userMeetingsList == null)
              const Expanded(
                child: JobListViewShimmer(
                  totalItems: 5,
                ),
              )
            else if (isPast
                ? meetingController.userMeetingsList!
                    .where((element) => isExpired(element.date, element.endTime) == true)
                    .isEmpty
                : meetingController.userMeetingsList!
                    .where((element) => isExpired(element.date, element.endTime) == false)
                    .isEmpty)
              Expanded(
                child: NoDataFound(
                  title: isPast ? AppTexts.noPastMeetingsTitle : AppTexts.noUpComingMeetingsTitle,
                  subTitle: AppTexts.noMeetingsDescription,
                  showRefreshButton: true,
                  refreshOnTap: () async {
                    meetingController.update();
                    await meetingController.getUserInvitedMeetingsListing(updatePage: false);
                  },
                ),
              )
            else
              Expanded(
                flex: 9,
                child: RefreshIndicator(
                  onRefresh: () async {
                    await meetingController.getUserInvitedMeetingsListing(updatePage: false);
                  },
                  child: ListView.builder(
                    controller: isPast
                        ? meetingController.userPastMeetingsScrollController
                        : meetingController.userUpcomingMeetingsScrollController,
                    itemCount: meetingController.userMeetingsList?.length,
                    physics: const ClampingScrollPhysics(),
                    itemBuilder: (context, index) {
                      if (isPast) {
                        if (isExpired(meetingController.userMeetingsList![index].date,
                            meetingController.userMeetingsList![index].endTime)) {
                          return CommonMeetingDetailTile(
                            meeting: meetingController.userMeetingsList![index],
                          );
                        } else {
                          return const SizedBox();
                        }
                      } else {
                        if (isExpired(meetingController.userMeetingsList![index].date,
                            meetingController.userMeetingsList![index].endTime)) {
                          return const SizedBox();
                        } else {
                          return CommonMeetingDetailTile(
                            meeting: meetingController.userMeetingsList![index],
                          );
                        }
                      }
                    },
                  ),
                ),
              ),
            if (meetingController.isLoadingMoreData)
              Expanded(flex: 1, child: Util().loadingStateForListing(context))
          ]));
    });
  }
}
