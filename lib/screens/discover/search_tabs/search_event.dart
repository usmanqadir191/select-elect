import 'dart:developer';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/screens/components/event_widgets/common_event_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/utils/extra_function.dart';

class SearchEvent extends StatelessWidget {
  final bool? isGeneral;

  const SearchEvent({super.key, this.isGeneral});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<DiscoverSearchController>(builder: (discoverSearchController) {
      return Padding(
        padding: EdgeInsets.only(bottom: 46.h, left: 16.w, right: 16.w),
        child: discoverSearchController.discoverSearchModel?.suggestedEvent == null
            ? const ListViewShimmer(
                totalItems: 6,
              )
            : (discoverSearchController.discoverSearchModel?.suggestedEvent?.isEmpty ?? true)
                ? const Align(
                    alignment: Alignment.center,
                    child: NoDataFound(
                      title: AppTexts.noDataFound,
                      subTitle: AppTexts.noEventFoundAgainstYourSearch,
                    ))
                : ListView.builder(
                    itemCount:
                        discoverSearchController.discoverSearchModel?.suggestedEvent?.length ?? 0,
                    shrinkWrap: true,
                    physics: const ScrollPhysics(),
                    padding: EdgeInsets.zero,
                    itemBuilder: (context, index) {
                      GlobalEventModel event = discoverSearchController
                          .discoverSearchModel!.suggestedEvent![index].eventModel!;
                      List<String> dateSplit = event.startDate!.split("-");
                      List<String> timeSplit = event.startTime!.split(":");
                      DateTime date = DateTime(int.parse(dateSplit[0]), int.parse(dateSplit[1]),
                          int.parse(dateSplit[2]));
                      DateTime time = DateTime(1, 1, 1, int.parse(timeSplit[0]),
                          int.parse(timeSplit[1]), int.parse(timeSplit[2]));

                      return CommonEventWidget(
                        eventImageHeight: 180.h,
                        margin: EdgeInsets.only(bottom: 12.h),
                        minusWidth: Get.width - 100.w,
                        eventImageWidth: double.infinity,
                        imageUrl:
                            "${addBaseUrlToImagePath(discoverSearchController.discoverSearchModel?.suggestedEvent?[index].page?.bannerImage)}",
                        eventTitle: event.title!,
                        pageTitle: event.partyDetail?.name ?? "",
                        location: discoverSearchController
                                .discoverSearchModel?.suggestedEvent?[index].page?.address ??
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
                        isPrivate:
                            event.eventHost?.id == Get.find<UserController>().userModel.value.id
                                ? true
                                : false,
                        onEventEdit: () {
                          ///TODO of event edit
                        },
                        isGoing: event.isGoing == true &&
                                event.eventHost?.id != Get.find<UserController>().userModel.value.id
                            ? 1
                            : 0,
                        onGoingTap: () async {
                          Get.put(EventController());
                          Get.find<EventController>()
                              .sendEventGoingRequest(event.id!, event.isGoing == true ? 0 : 1);
                        },
                        onTap: () {
                          log("hoiii");
                          Get.put(EventController());
                          Get.find<EventController>().goToEventDetail(event.id!);
                          // discoverSearchController.goToEventDetailScreen(event.id!);
                        },
                      );
                    },
                  ),
      );
    });
  }
}
