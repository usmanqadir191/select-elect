import 'dart:math' as math;
import 'package:clipboard/clipboard.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/local_report_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/event_widgets/common_event_detail_header.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/popup_menu/popup_menu_button.dart';
import 'package:select_elect/screens/components/shimmer/job_detail_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/events/event_timeline.dart';
import 'package:select_elect/screens/events/public_explore/explore_event_details_tab/event_detail_tab.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

import '../../components/common_tabbar/coomon_tabbar.dart';

class ExploreEventDetails extends StatelessWidget {
  final int index;

  const ExploreEventDetails({super.key, required this.index});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<EventController>(builder: (eventController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(actions: [
          if (eventController.eventsDetails.last.eventDetails != null &&
              eventController.eventsDetails.last.eventDetails?.id != null)
            CommonPopUpMenuButton(
                items: eventController.eventsDetails.last.eventDetails!.eventHost?.id ==
                        Get.find<UserController>().userModel.value.id
                    ? [
                        [AppTexts.inviteFollowers, AppAssets.addUserSvg],
                        [AppTexts.share, AppAssets.share1],
                        [AppTexts.copyLink, AppAssets.copy],
                        [AppTexts.editEvent, AppAssets.editPencilWhite],
                      ]
                    : [
                        [AppTexts.share, AppAssets.share1],
                        [AppTexts.copyLink, AppAssets.copy],
                        [AppTexts.report, AppAssets.reportWhiteSvg],
                      ],
                onSelected: (value) async {
                  if (value == 0) {
                    if (eventController.eventsDetails.last.eventDetails!.eventHost?.id ==
                        Get.find<UserController>().userModel.value.id) {
                      eventController.getFollowersListingRequest(
                          eventController.eventsDataListing.last.userId,
                          updatePage: false,
                          type: PageTypeEnums.Event.name);
                      Get.toNamed(routeInviteFollowers);
                    } else {
                      Uri? profileUrl = await generateDynamicLinkForPageProfile(
                          eventController.eventsDetails.last.eventDetails?.id ?? 0,
                          PageTypeEnums.Event,
                          eventController.eventsDetails.last.eventDetails?.eventHost?.id !=
                                  Get.find<UserController>().userModel.value.id
                              ? false
                              : true);
                      await shareIndent(eventController.eventsDetails.last.eventDetails?.title,
                          "${profileUrl?.toString()}");
                    }
                  }
                  if (value == 1) {
                    if (eventController.eventsDetails.last.eventDetails!.eventHost?.id ==
                        Get.find<UserController>().userModel.value.id) {
                      Uri? profileUrl = await generateDynamicLinkForPageProfile(
                          eventController.eventsDetails.last.eventDetails?.id ?? 0,
                          PageTypeEnums.Event,
                          eventController.eventsDetails.last.eventDetails?.eventHost?.id !=
                                  Get.find<UserController>().userModel.value.id
                              ? false
                              : true);
                      await shareIndent(eventController.eventsDetails.last.eventDetails?.title,
                          "${profileUrl?.toString()}");
                    } else {
                      Uri? profileUrl = await generateDynamicLinkForPageProfile(
                          eventController.eventsDetails.last.eventDetails?.id ?? 0,
                          PageTypeEnums.Event,
                          eventController.eventsDetails.last.eventDetails?.eventHost?.id !=
                                  Get.find<UserController>().userModel.value.id
                              ? false
                              : true);
                      FlutterClipboard.copy("${profileUrl?.toString()}").then((value) {
                        Util.showToast("Copied");
                      });
                    }
                  }
                  if (value == 2 &&
                      eventController.eventsDetails.last.eventDetails!.eventHost?.id !=
                          Get.find<UserController>().userModel.value.id) {
                    Get.back();
                    Get.find<CommonApiController>().localReportModel = LocalReportModel();
                    Get.find<CommonApiController>().localReportModel?.reportableId =
                        eventController.eventsDetails.last.eventDetails!.page!.user!.id!;
                    Get.find<CommonApiController>().localReportModel?.reportableType =
                        ReportTypeEnums.Event.name;
                    Get.find<CommonApiController>().localReportModel?.reportedToDetails =
                        eventController.eventsDetails.last.eventDetails!.title;
                    Get.find<CommonApiController>().update();
                    Get.toNamed(routeReport, arguments: {"reportFrom": AppTexts.event});
                  } else if (value == 2 &&
                      eventController.eventsDetails.last.eventDetails!.eventHost?.id ==
                          Get.find<UserController>().userModel.value.id) {
                    Uri? profileUrl = await generateDynamicLinkForPageProfile(
                        eventController.eventsDetails.last.eventDetails?.id ?? 0,
                        PageTypeEnums.Event,
                        eventController.eventsDetails.last.eventDetails?.page?.user?.id !=
                                Get.find<UserController>().userModel.value.id
                            ? false
                            : true);
                    FlutterClipboard.copy("${profileUrl?.toString()}").then((value) {
                      Util.showToast("Copied");
                    });
                  }
                  if (value == 3) {
                    Get.find<EventController>().updateEventDataAssignmentFunction(
                        eventController.eventsDetails.last.eventDetails!);
                  }
                }),
        ]),
        body: eventController.eventsDetails.last.eventDetails == null
            ? const JobDetailShimmer()
            : eventController.eventsDetails.last.eventDetails?.id == null
                ? const Center(
                    child: NoDataFound(
                      title: AppTexts.notFound,
                      subTitle: AppTexts.eventDetailsNotFoundDescription,
                    ),
                  )
                : DefaultTabController(
                    length: 2,
                    child: NestedScrollView(
                      controller: eventController.eventProfileScrollController,
                      floatHeaderSlivers: false,
                      headerSliverBuilder: (context, innerBoxIsScrolled) {
                        return [
                          SliverToBoxAdapter(
                              child: CommonEventDetailHeader(
                            eventImage: eventController
                                    .eventsDetails.last.eventDetails?.page?.bannerImage ??
                                "",
                            // pageTitle: eventController
                            //         .eventsDetails.last.eventDetails?.partyDetail?.name ??
                            //     "",
                            eventTitle: eventController.eventsDetails.last.eventDetails!.title!,
                            //level: eventController.eventsDetails.last.eventDetails!.level!.name!,
                            isGoing: eventController.eventsDetails.last.eventDetails?.isGoing,
                            tags: eventController.eventsDetails.last.eventDetails!.category!.title!,
                            goingOnTap: eventController
                                        .eventsDetails.last.eventDetails?.page?.createdBy !=
                                    Get.find<UserController>().userModel.value.id
                                ? () {
                                    eventController.sendEventGoingRequest(
                                        eventController.eventsDetails.last.eventDetails!.id!,
                                        eventController.eventsDetails.last.eventDetails?.isGoing ==
                                                true
                                            ? 0
                                            : 1);
                                  }
                                : null,
                            onEventEdit: () {
                              Get.find<EventController>().updateEventDataAssignmentFunction(
                                  eventController.eventsDetails.last.eventDetails!);
                            },
                            endDate: eventController.eventsDetails.last.eventDetails?.endDate ??
                                DateTime.now().toString(),
                            endTime: eventController.eventsDetails.last.eventDetails?.endTime ??
                                TimeOfDay.fromDateTime(DateTime.now()).toString(),
                            isPrivate:
                                eventController.eventsDetails.last.eventDetails!.eventHost?.id ==
                                    Get.find<UserController>().userModel.value.id,
                          )),
                          SliverToBoxAdapter(
                            child: WidgetSpacer(
                              height: 7.h,
                            ),
                          ),
                          SliverToBoxAdapter(
                            child: Container(),
                          ),
                          SliverPersistentHeader(
                            pinned: true,
                            floating: false,
                            delegate: _SliverAppBarDelegate(
                                maxHeight: 60.h,
                                minHeight: 60.h,
                                child: commonTabBar(exploreEventDetail)),
                          ),
                        ];
                      },
                      body: Container(
                        color: AppColors.background,
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Expanded(
                              child: TabBarView(
                                children: [
                                  const EventDetailTab(),
                                  EventTimeLine(index: index),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  ),
      );
    });
  }
}

class _SliverAppBarDelegate extends SliverPersistentHeaderDelegate {
  _SliverAppBarDelegate({
    required this.minHeight,
    required this.maxHeight,
    required this.child,
  });

  final double minHeight;
  final double maxHeight;
  final Widget child;

  @override
  double get minExtent => minHeight;

  @override
  double get maxExtent => math.max(maxHeight, minHeight);

  @override
  Widget build(BuildContext context, double shrinkOffset, bool overlapsContent) {
    return SizedBox.expand(child: child);
  }

  @override
  bool shouldRebuild(_SliverAppBarDelegate oldDelegate) {
    return maxHeight != oldDelegate.maxHeight ||
        minHeight != oldDelegate.minHeight ||
        child != oldDelegate.child;
  }
}
