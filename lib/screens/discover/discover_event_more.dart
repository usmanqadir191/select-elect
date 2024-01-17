import 'dart:developer';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/event_widgets/common_event_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/event_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class DiscoverEventMore extends StatelessWidget {
  const DiscoverEventMore({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(builder: (discoverSearchController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(centerTitle: false, title: "Discover Events", elevation: 4, actions: [
          GestureDetector(
            onTap: () {
              discoverSearchController.animateSearchTabToRelatedTab(PageTypeEnums.Event);
              discoverSearchController.getSearchQueriesFromHive();
              discoverSearchController.isGeneralSearch.value = false;
              discoverSearchController.searchController.clear();
              discoverSearchController.update();
              Get.toNamed(routeSearch, arguments: false);
            },
            child: Padding(
              padding: EdgeInsets.only(right: 16.w),
              child: SvgPicture.asset(
                AppAssets.search,
              ),
            ),
          ),
        ]),
        body: Column(
          children: [
            WidgetSpacer(
              height: 16.h,
            ),
            discoverSearchController.suggestedEventsListing == null
                ? const Expanded(
                    child: EventListingShimmer(
                        // totalItems: 8,
                        ))
                : (discoverSearchController.suggestedEventsListing?.isEmpty ?? true)
                    ? const Expanded(
                        child: Center(
                            child: NoDataFound(
                                title: AppTexts.noDataFound,
                                subTitle: AppTexts.noEventFoundPleaseCompleteProfile)))
                    : Expanded(
                        child: ListView.builder(
                          itemCount: discoverSearchController.suggestedEventsListing?.length ?? 0,
                          shrinkWrap: true,
                          controller: discoverSearchController.suggestedEventScrollController,
                          physics: const ScrollPhysics(),
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          itemBuilder: (context, index) {
                            GlobalEventModel event =
                                discoverSearchController.suggestedEventsListing![index].eventModel!;
                            List<String> dateSplit = event.startDate!.split("-");
                            List<String> timeSplit = event.startTime!.split(":");
                            DateTime date = DateTime(int.parse(dateSplit[0]),
                                int.parse(dateSplit[1]), int.parse(dateSplit[2]));
                            DateTime time = DateTime(1, 1, 1, int.parse(timeSplit[0]),
                                int.parse(timeSplit[1]), int.parse(timeSplit[2]));
                            log("event-->${event.isGoing}");
                            return CommonEventWidget(
                              eventImageHeight: 180.h,
                              margin: EdgeInsets.only(bottom: 12.h),
                              minusWidth: Get.width - 100.w,
                              eventImageWidth: double.infinity,
                              imageUrl:
                                  "${addBaseUrlToImagePath(discoverSearchController.suggestedEventsListing?[index].page?.bannerImage)}",
                              eventTitle: event.title!,
                              pageTitle: event.partyDetail?.name ?? "",
                              location: discoverSearchController
                                      .suggestedEventsListing?[index].page?.address ??
                                  "",
                              dateTime: "Starts ${functionToFormatTheDate(date.toString(), [
                                    dd,
                                    " ",
                                    M
                                  ])} at ${functionToFormatTheTime(TimeOfDay.fromDateTime(time), context, false)}",
                              endDate: event.endDate,
                              endTime: event.endTime,
                              eventModel: event,
                              hostName:
                                  "${event.eventHost?.firstName ?? ""} ${event.eventHost?.lastName ?? ""}",
                              buttonWidth: double.infinity,
                              hostImageUrl: event.eventHost?.profileImage ?? "",
                              isPrivate: event.eventHost?.id ==
                                      Get.find<UserController>().userModel.value.id
                                  ? true
                                  : false,
                              onEventEdit: () {
                                ///TODO of event edit
                              },
                              isGoing: event.isGoing == true ? 1 : 0,
                              onGoingTap: () async {
                                Get.put(EventController());
                                if (Get.isRegistered<EventController>()) {
                                  Get.find<EventController>().sendEventGoingRequest(
                                      event.id!, event.isGoing == true ? 0 : 1);

                                  // Get.put(EventController());
                                  // if (Get.isRegistered<EventController>()) {
                                  //   bool? response = await Get.find<EventController>()
                                  //       .sendEventGoingRequest(
                                  //           event.id!, event.isGoing == true ? 0 : 1);
                                  //   if (response == true) {
                                  //     log("goinggg true");
                                  //     discoverSearchController.suggestedEventsListing?[index]
                                  //         .eventModel!.isGoing = event.isGoing == true ? false : true;
                                  //     discoverSearchController.update();
                                  //   }
                                }
                              },
                              onTap: () {
                                Get.put(EventController());
                                Get.find<EventController>().goToEventDetail(event.id!);
                              },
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
