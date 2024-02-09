import 'dart:io';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/divider/common_divider_light_color.dart';
import 'package:select_elect/screens/components/event_widgets/common_detail_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../../components/expandable_general_text.dart';

class EventDetailTab extends StatelessWidget {
  const EventDetailTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventController>(builder: (eventController) {
      List<String> dateSplit =
          eventController.eventsDetails.last.eventDetails!.startDate!.split("-");
      List<String> endDateSplit =
          eventController.eventsDetails.last.eventDetails!.endDate!.split("-");
      List<String> timeSplit =
          eventController.eventsDetails.last.eventDetails!.startTime!.split(":");
      List<String> endTimeSplit =
          eventController.eventsDetails.last.eventDetails!.endTime!.split(":");
      DateTime date =
          DateTime(int.parse(dateSplit[0]), int.parse(dateSplit[1]), int.parse(dateSplit[2]));
      DateTime endDate = DateTime(
          int.parse(endDateSplit[0]), int.parse(endDateSplit[1]), int.parse(endDateSplit[2]));
      DateTime time = DateTime(
          1, 1, 1, int.parse(timeSplit[0]), int.parse(timeSplit[1]), int.parse(timeSplit[2]));
      DateTime endTime = DateTime(1, 1, 1, int.parse(endTimeSplit[0]), int.parse(endTimeSplit[1]),
          int.parse(endTimeSplit[2]));
      return ListView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        children: [
          CommonEventDetailTile(
              svg: AppAssets.checkEmpty,
              title: "${eventController.eventsDetails.last.eventDetails?.totalGoing} going"),
          CommonEventDetailTile(
            svg: AppAssets.marker,
            title:
                (eventController.eventsDetails.last.eventDetails?.eventVenue?.address?.isNotEmpty ??
                        false)
                    ? eventController.eventsDetails.last.eventDetails!.eventVenue!.address!
                    : AppTexts.notAvailable,
            showArrow: false,
            onTap: () {},
          ),
          CommonEventDetailTile(
              svg: AppAssets.clockSvg,
              title: "${functionToFormatTheDate(date.toString(), [
                    dd,
                    " ",
                    M
                  ])} at ${functionToFormatTheTime(TimeOfDay.fromDateTime(time), context, false)} – ${functionToFormatTheDate(endDate.toString(), [
                    dd,
                    " ",
                    M
                  ])} at ${functionToFormatTheTime(TimeOfDay.fromDateTime(endTime), context, false)}"),
          CommonDividerLightColor(
            height: 16.h,
          ),
          Text(
            AppTexts.about,
            style: AppTextStyle.headingH6,
          ),
          GeneralExpandableText(
            max: eventController.eventsDetails.last.eventDetails!.description!.length < 150
                ? 1
                : 0.260,
            text: eventController.eventsDetails.last.eventDetails!.description!,
            isExpanded: eventController.eventsDetails.last.eventDetails!.isExpanded,
            mainTextStyle: AppTextStyle.bodyNormalRegular,
            onTap: () {
              eventController.eventsDetails.last.eventDetails!.isExpanded = true;
              eventController.update();
            },
            lessOnTap: () {
              eventController.eventsDetails.last.eventDetails!.isExpanded = false;
              eventController.update();
            },
          ),
          WidgetSpacer(
            height: 12.h,
          ),
          if (eventController.eventsDetails.last.eventDetails != null &&
              eventController.eventsDetails.last.eventDetails?.category != null &&
              eventController.eventsDetails.last.eventDetails!.category!.title!.isNotEmpty)
            Text(
              AppTexts.category,
              style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
            ),
          if (eventController.eventsDetails.last.eventDetails != null &&
              eventController.eventsDetails.last.eventDetails?.category != null &&
              eventController.eventsDetails.last.eventDetails!.category!.title!.isNotEmpty)
            Text(
              eventController.eventsDetails.last.eventDetails?.category?.title ?? "",
              style: AppTextStyle.bodyNormalRegular,
            ),
          if (eventController.eventsDetails.last.eventDetails?.partyDetail != null &&
              eventController.eventsDetails.last.eventDetails!.partyDetail!.name!.isNotEmpty)
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 12.h,
                ),
                Text(
                  AppTexts.partyAffiliation,
                  style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
                ),
                Text(
                  eventController.eventsDetails.last.eventDetails?.partyDetail?.name ?? "",
                  style: AppTextStyle.bodyNormalRegular,
                ),
              ],
            ),
          WidgetSpacer(
            height: 12.h,
          ),
          if (eventController.eventsDetails.last.eventDetails != null &&
              eventController.eventsDetails.last.eventDetails!.level != null &&
              eventController.eventsDetails.last.eventDetails!.level!.name!.isNotEmpty)
            Text(
              AppTexts.level,
              style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
            ),
          if (eventController.eventsDetails.last.eventDetails != null &&
              eventController.eventsDetails.last.eventDetails!.level != null &&
              eventController.eventsDetails.last.eventDetails!.level!.name!.isNotEmpty)
            Text(
              eventController.eventsDetails.last.eventDetails!.level?.name ?? "",
              style: AppTextStyle.bodyNormalRegular,
            ),
          WidgetSpacer(
            height: 4.h,
          ),
          const CommonDividerLightColor(),
          Text(
            AppTexts.hostedBy,
            style: AppTextStyle.headingH6,
          ),
          WidgetSpacer(
            height: 8.h,
          ),
          Container(
            padding: EdgeInsets.symmetric(vertical: 16.h, horizontal: 16.w),
            decoration: BoxDecoration(
                color: AppColors.primary100, borderRadius: BorderRadius.circular(8.r)),
            child: Column(
              children: [
                ClipOval(
                  child: CommonCacheNetworkLetter(
                    imgUrl: addBaseUrlToImagePath(
                        eventController.eventsDetails.last.eventDetails?.eventHost?.profileImage),
                    width: 100.h,
                    height: 100.h,
                    errorImg: splitFullNameToFirstAndLastName(
                        "${eventController.eventsDetails.last.eventDetails?.eventHost?.firstName ?? ""} ${eventController.eventsDetails.last.eventDetails?.eventHost?.lastName ?? ""}"),
                    isPending: false,
                    errorImageSize: 30.sp,
                  ),
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                Text(
                  "${eventController.eventsDetails.last.eventDetails?.eventHost?.firstName ?? ""} ${eventController.eventsDetails.last.eventDetails?.eventHost?.lastName ?? ""}",
                  style: AppTextStyle.headingsH5,
                ),
                if (eventController.eventsDetails.last.eventDetails?.eventHost?.id !=
                    Get.find<UserController>().userModel.value.id)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      MainButton(
                        onTap: () {
                          followUnFollowDataController.followUnFollowOnTap(
                              eventController.eventsDetails.last.eventDetails!.eventHost!,
                              FollowablePlaces.evenHost,
                              pageType: PageTypeEnums.User);
                        },
                        height: 40.h,
                        title:
                            eventController.eventsDetails.last.eventDetails!.eventHost!.isFollowed!
                                ? AppTexts.unfollow
                                : AppTexts.follow,
                        width: double.maxFinite,
                        isActive: true,
                      ),
                    ],
                  )
              ],
            ),
          ),
          WidgetSpacer(
            height: Platform.isIOS ? 52.h : 28.h,
          ),
        ],
      );
    });
  }
}
