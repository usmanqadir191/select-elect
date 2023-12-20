import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/screens/components/event_widgets/common_event_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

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
            if (eventsController.goingEventsListing == null ||
                eventsController.goingEventsListing!.isNotEmpty)
              WidgetSpacer(
                height: 16.h,
              ),
            if (eventsController.goingEventsListing == null ||
                eventsController.goingEventsListing!.isNotEmpty)
              GestureDetector(
                onTap: () {
                  ///:-Todo See All
                },
                child: Padding(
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
                        style: AppTextStyle.bodySmallBold.copyWith(color: AppColors.secondary500),
                      ),
                    ],
                  ),
                ),
              ),
            if (eventsController.goingEventsListing == null ||
                eventsController.goingEventsListing!.isNotEmpty)
              WidgetSpacer(
                height: 16.h,
              ),
            if (eventsController.goingEventsListing == null ||
                eventsController.goingEventsListing!.isNotEmpty)
              SizedBox(
                height: eventsController.goingEventsListing == null ||
                        eventsController.goingEventsListing!.isEmpty
                    ? 100.h
                    : 414.h,
                width: Get.width,
                child: eventsController.goingEventsListing == null
                    ? const ListViewShimmer(
                        totalItems: 4,
                      )
                    : eventsController.goingEventsListing!.isEmpty
                        ? const Center(
                            child: NoDataFound(
                                title: AppTexts.noEventsFound,
                                subTitle: AppTexts.noMeetingsDescription),
                          )
                        : ListView.builder(
                            itemCount: eventsController.goingEventsListing?.length ?? 0,
                            shrinkWrap: false,
                            scrollDirection: Axis.horizontal,
                            padding: EdgeInsets.only(left: 16.w, right: 16.w),
                            physics: const BouncingScrollPhysics(),
                            itemBuilder: (context, index) {
                              GlobalEventModel event =
                                  eventsController.exploreEventsListing![index];
                              List<String> dateSplit = event.startDate!.split("-");
                              List<String> timeSplit = event.startTime!.split(":");
                              DateTime date = DateTime(int.parse(dateSplit[0]),
                                  int.parse(dateSplit[1]), int.parse(dateSplit[2]));
                              DateTime time = DateTime(1, 1, 1, int.parse(timeSplit[0]),
                                  int.parse(timeSplit[1]), int.parse(timeSplit[2]));
                              return GestureDetector(
                                onTap: () {
                                  // Get.toNamed(routeExploreEventDetail);
                                  ///TODO of going events on tap
                                },
                                child: CommonEventWidget(
                                  eventImageHeight: 180.h,
                                  margin: EdgeInsets.only(bottom: 12.h),
                                  eventImageWidth: double.infinity,
                                  imageUrl: event.page?.bannerImage ?? "",
                                  eventTitle: event.title!,
                                  pageTitle: event.partyDetail?.name ?? "",
                                  location: event.eventVenue?.address ?? "",
                                  dateTime: "Starts ${functionToFormatTheDate(date.toString(), [
                                        dd,
                                        " ",
                                        M
                                      ])} at ${functionToFormatTheTime(TimeOfDay.fromDateTime(time), context, false)}",
                                  hostName:
                                      "${event.user?.firstName ?? ""} ${event.user?.lastName ?? ""}",
                                  buttonWidth: double.infinity,
                                  hostImageUrl: event.user?.profileImage ?? "",
                                  isPrivate: event.user?.id ==
                                      Get.find<UserController>().userModel.value.id,
                                  onEventEdit: () {
                                    ///TODO of event edit
                                  },
                                  isGoing: event.isGoing == true ? 1 : 0,
                                  onGoingTap: () async {
                                    Util.showLoading(AppTexts.pleaseWait);
                                    bool? response = await eventsController.sendEventGoingRequest(
                                        event.id!, event.isGoing == true ? 0 : 1);
                                    if (response == true) {
                                      Util.dismiss();
                                      eventsController.exploreEventsListing![index].isGoing =
                                          event.isGoing == true ? false : true;
                                      eventsController.update();
                                    } else {
                                      Util.dismiss();
                                    }
                                  },
                                  onTap: () {
                                    eventsController.goToEventDetail(event.id!);
                                  },
                                ),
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
                          title: AppTexts.noEventsFound, subTitle: AppTexts.noMeetingsDescription),
                    )
                  else
                    ListView.builder(
                      itemCount: eventsController.exploreEventsListing?.length ?? 0,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        GlobalEventModel event = eventsController.exploreEventsListing![index];
                        List<String> dateSplit = event.startDate!.split("-");
                        List<String> timeSplit = event.startTime!.split(":");
                        DateTime date = DateTime(int.parse(dateSplit[0]), int.parse(dateSplit[1]),
                            int.parse(dateSplit[2]));
                        DateTime time = DateTime(1, 1, 1, int.parse(timeSplit[0]),
                            int.parse(timeSplit[1]), int.parse(timeSplit[2]));
                        return CommonEventWidget(
                          eventImageHeight: 180.h,
                          margin: EdgeInsets.only(bottom: 12.h),
                          eventImageWidth: double.infinity,
                          imageUrl: event.page?.bannerImage ?? "",
                          eventTitle: event.title!,
                          pageTitle: event.partyDetail?.name ?? "",
                          location: event.eventVenue?.address ?? "",
                          dateTime: "Starts ${functionToFormatTheDate(date.toString(), [
                                dd,
                                " ",
                                M
                              ])} at ${functionToFormatTheTime(TimeOfDay.fromDateTime(time), context, false)}",
                          hostName: "${event.user?.firstName ?? ""} ${event.user?.lastName ?? ""}",
                          buttonWidth: double.infinity,
                          hostImageUrl: event.user?.profileImage ?? "",
                          isPrivate:
                              event.user?.id == Get.find<UserController>().userModel.value.id,
                          onEventEdit: () {
                            ///TODO of event edit
                          },
                          isGoing: event.isGoing == true ? 1 : 0,
                          onGoingTap: () async {
                            Util.showLoading(AppTexts.pleaseWait);
                            bool? response = await eventsController.sendEventGoingRequest(
                                event.id!, event.isGoing == true ? 0 : 1);
                            if (response == true) {
                              Util.dismiss();
                              eventsController.exploreEventsListing![index].isGoing =
                                  event.isGoing == true ? false : true;
                              eventsController.update();
                            } else {
                              Util.dismiss();
                            }
                          },
                          onTap: () {
                            eventsController.goToEventDetail(event.id!);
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
