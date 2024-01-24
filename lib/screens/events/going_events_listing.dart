import 'dart:developer';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/event_widgets/common_event_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/event_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class GoingEventsListing extends StatelessWidget {
  const GoingEventsListing({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventController>(builder: (eventsController) {
      return Scaffold(
        appBar: customAppBar(title: AppTexts.eventsYourAreGoingTo, centerTitle: false, actions: [
          AppBarActionButton(
            onTap: () {
              Get.toNamed(routeSearch);
            },
            svg: AppAssets.search,
          )
        ]),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              WidgetSpacer(
                height: 16.h,
              ),
              if (eventsController.goingEventsListing == null)
                const Expanded(
                  child: EventListingShimmer(),
                )
              else if (eventsController.goingEventsListing!.isEmpty)
                const Expanded(
                  child: NoDataFound(
                      title: AppTexts.noEventsFound, subTitle: AppTexts.tapOnPlusToCreateEvent),
                )
              else
                Expanded(
                  child: SmartRefresher(
                    controller: eventsController.goingEventsRefreshController,
                    scrollController: eventsController.goingEventsScrollController,
                    enablePullUp: true,
                    onRefresh: () async {
                      await eventsController.getEventsListingRequest(null, isPublic: 1, isGoing: 1);
                      eventsController.goingEventsRefreshController.refreshCompleted();
                      return;
                    },
                    child: ListView.builder(
                      controller: eventsController.goingEventsScrollController,
                      itemCount: eventsController.goingEventsListing!.length,
                      physics: const ClampingScrollPhysics(),
                      padding: EdgeInsets.only(bottom: 40.h),
                      itemBuilder: (context, index) {
                        GlobalEventModel event = eventsController.goingEventsListing![index];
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
                          endDate: event.endDate,
                          endTime: event.endTime,
                          hostName:
                              "${event.eventHost?.firstName ?? ""} ${event.eventHost?.lastName ?? ""}",
                          buttonWidth: double.infinity,
                          isGoing: event.isGoing == true ? 1 : 0,
                          hostImageUrl: event.eventHost?.profileImage ?? "",
                          isPrivate: event.page?.createdBy ==
                              Get.find<UserController>().userModel.value.id,
                          eventModel: event,
                          onEventEdit: () {
                            ///TODO of event edit
                          },
                          onGoingTap: () {
                            ///TODO of going on tap
                          },
                          onTap: () {
                            eventsController.goToEventDetail(event.userId!, event.id!);
                          },
                        );
                      },
                    ),
                  ),
                ),
            ],
          ),
        ),
      );
    });
  }
}
