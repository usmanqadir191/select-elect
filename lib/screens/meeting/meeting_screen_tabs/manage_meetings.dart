import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/meeting_widget/common_meeting_detail_tile.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/job_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ManageMeeting extends StatelessWidget {
  final MeetingStatusEnums meetingStatusEnums;

  const ManageMeeting({super.key, required this.meetingStatusEnums});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          WidgetSpacer(
            height: 16.h,
          ),
          if (meetingController.globalMeetingList == null)
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: const JobListViewShimmer(
                  totalItems: 5,
                ),
              ),
            )
          else if (meetingController.globalMeetingList!.isEmpty &&
              meetingStatusEnums == MeetingStatusEnums.manage)
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: NoDataFound(
                    title: AppTexts.noMeetingsYet,
                    titleSize: 14.sp,
                    subTitle: AppTexts.tapOnPlusButtonToCreateMeeting),
              ),
            )
          else if (meetingController.globalMeetingList!
                  .where((element) => isExpired(element.date, element.endTime) == false)
                  .toList()
                  .isEmpty &&
              meetingStatusEnums == MeetingStatusEnums.upcoming)
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: NoDataFound(
                    title: AppTexts.noMeetingsYet,
                    titleSize: 14.sp,
                    subTitle: AppTexts.tapOnPlusButtonToCreateMeeting),
              ),
            )
          else if (meetingController.globalMeetingList!
                  .where((element) => isExpired(element.date, element.endTime) == true)
                  .toList()
                  .isEmpty &&
              meetingStatusEnums == MeetingStatusEnums.past)
            Expanded(
              child: Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: NoDataFound(
                    title: AppTexts.noMeetingsYet,
                    titleSize: 14.sp,
                    subTitle: AppTexts.tapOnPlusButtonToCreateMeeting),
              ),
            )
          else
            Expanded(
              flex: 9,
              child: ListView.builder(
                controller: meetingStatusEnums == MeetingStatusEnums.manage
                    ? meetingController.manageMeetingScrollController
                    : meetingStatusEnums == MeetingStatusEnums.upcoming
                        ? meetingController.manageUpcomingMeetingScrollController
                        : meetingController.managePastMeetingScrollController,
                itemCount: meetingController.globalMeetingList?.length ?? 0,
                physics: const ClampingScrollPhysics(),
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                itemBuilder: (context, index) {
                  if (meetingStatusEnums == MeetingStatusEnums.manage) {
                    return CommonMeetingDetailTile(
                        meeting: meetingController.globalMeetingList![index]);
                  } else if (meetingStatusEnums == MeetingStatusEnums.past) {
                    if (isExpired(meetingController.globalMeetingList![index].date,
                        meetingController.globalMeetingList![index].endTime)) {
                      return CommonMeetingDetailTile(
                          meeting: meetingController.globalMeetingList![index]);
                    } else {
                      return const SizedBox();
                    }
                  } else {
                    if (isExpired(meetingController.globalMeetingList![index].date,
                        meetingController.globalMeetingList![index].endTime)) {
                      return const SizedBox();
                    } else {
                      return CommonMeetingDetailTile(
                          meeting: meetingController.globalMeetingList![index]);
                    }
                  }
                },
              ),
            ),
          if(meetingController.isLoadingMoreData)
          Expanded(
              flex: 2,
              child: Center(child: Util().loadingStateForListing(context),))
        ],
      );
    });
  }
}
