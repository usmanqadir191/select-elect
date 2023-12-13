import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/screens/components/event_widgets/common_event_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class ExploreTab extends StatelessWidget {
  const ExploreTab({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventController>(builder: (eventsController) {
      return SingleChildScrollView(
        child: Column(
          // padding: EdgeInsets.symmetric(horizontal: 16.w),
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            WidgetSpacer(
              height: 16.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    AppTexts.eventsYourAreGoingTo,
                    style: AppTextStyle.headingH6,
                  ),
                  Text(
                    AppTexts.seeAll,
                    style: AppTextStyle.bodySmallBold
                        .copyWith(color: AppColors.secondary500),
                  ),
                ],
              ),
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            SizedBox(
              height: 414.h,
              width: Get.width,
              child: ListView.builder(
                itemCount: 5,
                shrinkWrap: false,
                scrollDirection: Axis.horizontal,
                padding: EdgeInsets.only(left: 16.w, right: 16.w),
                physics: const BouncingScrollPhysics(),
                itemBuilder: (context, index) {
                  return GestureDetector(
                    onTap: () {
                      Get.toNamed(routeExploreEventDetail);
                    },
                    child: const CommonEventWidget(
                        imageUrl: "",
                        eventTitle: "Event Title",
                        pageTitle: "DEMOCRATS",
                        location: "Lawrence,Kansas",
                        dateTime: "Starts 23 Oct at 12:00 PM",
                        hostName: "Host Name",
                        hostImageUrl: ""),
                  );
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Text(
                    AppTexts.exploreEvents,
                    style: AppTextStyle.headingH6,
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  if (eventsController.exploreEventsListing == null)
                    const ListViewShimmer(
                      totalItems: 4,
                    )
                  else if (eventsController.exploreEventsListing!.isEmpty)
                    const Center(
                      child: NoDataFound(
                          title: AppTexts.noEventsFound,
                          subTitle: AppTexts.noMeetingsDescription),
                    )
                  else
                    ListView.builder(
                      itemCount:
                          eventsController.exploreEventsListing?.length ?? 0,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        GlobalEventModel event =
                            eventsController.exploreEventsListing![index];
                        List<String> dateSplit = event.startDate!.split("-");
                        List<String> timeSplit = event.startTime!.split(":");
                        DateTime date = DateTime(int.parse(dateSplit[0]),
                            int.parse(dateSplit[1]), int.parse(dateSplit[2]));
                        DateTime time = DateTime(
                            1,
                            1,
                            1,
                            int.parse(timeSplit[0]),
                            int.parse(timeSplit[1]),
                            int.parse(timeSplit[2]));
                        return CommonEventWidget(
                          eventImageHeight: 180.h,
                          margin: EdgeInsets.only(bottom: 12.h),
                          eventImageWidth: double.infinity,
                          imageUrl: "",
                          eventTitle: event.title!,
                          pageTitle: event.partyDetail?.name ?? "",
                          location: event.eventVenue?.address ?? "",
                          dateTime:
                              "Starts ${functionToFormatTheDate(date.toString(), [
                                dd,
                                " ",
                                M
                              ])} at ${functionToFormatTheTime(TimeOfDay.fromDateTime(time), context, false)}",
                          hostName:
                              "${event.user?.firstName ?? ""} ${event.user?.lastName ?? ""}",
                          buttonWidth: double.infinity,
                          hostImageUrl: event.user?.profileImage ?? "",
                          isPrivate: event.user?.id ==
                              eventsController
                                  .exploreEventsListing![index].userId,
                          onEventEdit: () {
                            ///TODO of event edit
                          },
                          onGoingTap: () {
                            ///TODO of going on tap
                          },
                          onTap: () {
                            if (eventsController.eventDetails?.id == null ||
                                eventsController.eventDetails?.id != event.id) {
                              eventsController.eventDetails = null;
                              eventsController.getEventDetails(event.id!);
                            }
                            Get.toNamed(routeExploreEventDetail);
                          },
                        );
                      },
                    ),
                ],
              ),
            ),
            WidgetSpacer(
              height: 42.h,
            ),
          ],
        ),
      );
    });
  }
}
