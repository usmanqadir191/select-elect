import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class MeetingDetailInvitees extends StatelessWidget {
  const MeetingDetailInvitees({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MeetingController>(builder: (meetingController) {
      return ListView(
        shrinkWrap: true,
        children: [
          WidgetSpacer(
            height: 8.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                if (meetingController.meetingDetails?.meetingMembers == null)
                  const ListViewShimmer(
                    totalItems: 4,
                  )
                else if (meetingController.meetingDetails?.meetingMembers?.isEmpty ?? true)
                  SizedBox(
                    height: Get.height * 0.7,
                    child: Center(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: 30.h),
                        child: const NoDataFound(
                            title: AppTexts.noMemberFoundTitle,
                            subTitle: AppTexts.noMemberFoundDescription),
                      ),
                    ),
                  )
                else
                  ListView.builder(
                    itemCount: meetingController.meetingDetails?.meetingMembers?.length ?? 0,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      return Container(
                        padding: EdgeInsets.symmetric(vertical: 8.h),
                        child: Row(
                          children: [
                            ClipOval(
                              child: CommonCacheNetworkLetter(
                                imgUrl: addBaseUrlToImagePath(meetingController
                                        .meetingDetails!.meetingMembers![index].profileImage ??
                                    ""),
                                width: 40.h,
                                height: 40.h,
                                errorImg: meetingController
                                            .meetingDetails!.meetingMembers![index].firstName !=
                                        null
                                    ? splitFullNameToFirstAndLastName(
                                        "${meetingController.meetingDetails!.meetingMembers![index].firstName ?? ""} ${meetingController.meetingDetails?.meetingMembers![index].lastName ?? ""}")
                                    : splitFullNameToFirstAndLastName(meetingController
                                            .meetingDetails?.meetingMembers![index].email ??
                                        ""),
                                isPending: false,
                              ),
                            ),
                            WidgetSpacer(
                              width: 16.w,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  meetingController
                                              .meetingDetails!.meetingMembers![index].firstName !=
                                          null
                                      ? "${meetingController.meetingDetails!.meetingMembers![index].firstName ?? ""} ${meetingController.meetingDetails?.meetingMembers![index].lastName ?? ""}"
                                      : meetingController
                                              .meetingDetails?.meetingMembers![index].email ??
                                          "",
                                  style: AppTextStyle.bodySmallRegular,
                                ),
                                Text(
                                  meetingController.meetingDetails!.meetingMembers![index]
                                          .meetingsPivot?.status ??
                                      "",
                                  style: AppTextStyle.bodySmallRegular
                                      .copyWith(color: AppColors.generalSecondary),
                                ),
                              ],
                            )
                          ],
                        ),
                      );
                    },
                  ),
                WidgetSpacer(
                  height: 40.h,
                ),
              ],
            ),
          ),
        ],
      );
    });
  }
}
