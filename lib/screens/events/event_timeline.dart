import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/timeline_models/poll_answer_model.dart';
import 'package:select_elect/screens/components/box_shadow.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/home/polls/sampl_poll.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class EventTimeLine extends StatelessWidget {
  final bool? fromProfile;
  final int index;

  const EventTimeLine(
      {super.key, this.fromProfile = false, required this.index});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.generalBG1,
      child: GetBuilder<EventController>(builder: (eventController) {
        return Stack(
          children: [
            if (eventController.eventsDetails.last.eventTimeline == null)
              const Column(
                children: [
                  Expanded(
                    child: ListViewShimmer(
                      totalItems: 8,
                    ),
                  ),
                ],
              )
            else if (eventController.eventsDetails.last.eventTimeline!.isEmpty)

              ///no posts
              ///found widget
              Column(
                children: [
                  Expanded(
                    child: Align(
                        alignment: Alignment.center,
                        child: Padding(
                          padding: EdgeInsets.symmetric(horizontal: 16.w),
                          child: NoDataFound(
                            title: AppTexts.noPostsHeading,
                            subTitle: fromProfile!
                                ? AppTexts.tapOnPlusButtonToCreatePost
                                : AppTexts.nothingPostedYetFromThisUser,
                          ),
                        )),
                  ),
                ],
              )
            else
              Column(
                children: [
                  Expanded(
                    child: ListView.builder(
                        controller: eventController
                            .eventsDetails[index].timelineScrollController,
                        itemCount: eventController
                                .eventsDetails.last.eventTimeline?.length ??
                            0,
                        physics: const ClampingScrollPhysics(),
                        shrinkWrap: false,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: NewsFeedWidget(
                              index: index,
                              fromProfile: eventController.eventsDetails.last
                                      .eventDetails?.page?.createdBy ==
                                  Get.find<UserController>().userModel.value.id,
                              timelineTypeEnum: TimelineTypeEnums.EventTimeline,
                              title: returnNameForPost(eventController
                                  .eventsDetails
                                  .last
                                  .eventTimeline?[index]
                                  .user),
                              globalTimelineModel: eventController
                                  .eventsDetails.last.eventTimeline?[index],
                              captionReadMoreOnTap: () {
                                eventController.eventsDetails.last
                                    .eventTimeline?[index].isExpanded = true;
                                eventController.update();
                              },
                              isLiked: eventController.eventsDetails.last
                                  .eventTimeline?[index].isLiked,
                              captionReadLessOnTap: () {
                                eventController.eventsDetails.last
                                    .eventTimeline?[index].isExpanded = false;
                                eventController.update();
                              },
                              likeOnTap: () async {
                                if (eventController.eventsDetails.last
                                        .eventTimeline?[index].isLiked ==
                                    true) {
                                  GeneralResponseModel? response =
                                      await Get.find<HomeController>()
                                          .unlikeAPost(eventController
                                              .eventsDetails
                                              .last
                                              .eventTimeline![index]
                                              .id!);
                                  if (response?.status?.success == true) {
                                    eventController.eventsDetails.last
                                        .eventTimeline?[index].isLiked = false;
                                    eventController
                                        .eventsDetails
                                        .last
                                        .eventTimeline?[index]
                                        .likesCount = eventController
                                            .eventsDetails
                                            .last
                                            .eventTimeline![index]
                                            .likesCount! -
                                        1;
                                    eventController.update();
                                  }
                                } else {
                                  GeneralResponseModel? response =
                                      await Get.find<HomeController>()
                                          .likeAPost(eventController
                                              .eventsDetails
                                              .last
                                              .eventTimeline![index]
                                              .id!);
                                  if (response?.status?.success == true) {
                                    eventController.eventsDetails.last
                                        .eventTimeline?[index].isLiked = true;
                                    eventController
                                        .eventsDetails
                                        .last
                                        .eventTimeline?[index]
                                        .likesCount = eventController
                                            .eventsDetails
                                            .last
                                            .eventTimeline![index]
                                            .likesCount! +
                                        1;
                                    eventController.update();
                                  }
                                }
                              },
                              pageTypeEnums: PageTypeEnums.Event,
                              onVote: (PollOption pollOption) async {
                                int id = Get.find<HomeController>()
                                    .findVotedAnswerId(eventController
                                        .eventsDetails
                                        .last
                                        .eventTimeline![index]
                                        .pollModel!
                                        .poleAnswers!);
                                GeneralResponseModel? response =
                                    await Get.find<CommonApiController>()
                                        .voteOnPoll(
                                            Get.find<UserController>()
                                                .userModel
                                                .value
                                                .id!,
                                            eventController
                                                .eventsDetails
                                                .last
                                                .eventTimeline![index]
                                                .pollModel!
                                                .id!,
                                            int.parse(
                                                pollOption.id.toString()));
                                if (id == 0) {
                                  if (response?.status?.success == true) {
                                    log("iin if");
                                    PoleAnswers poleAnswer = eventController
                                        .eventsDetails
                                        .last
                                        .eventTimeline![index]
                                        .pollModel!
                                        .poleAnswers!
                                        .where((element) =>
                                            element.id.toString() ==
                                            pollOption.id)
                                        .toList()
                                        .first;
                                    poleAnswer.votesCount =
                                        poleAnswer.votesCount! + 1;
                                    poleAnswer.isVoted = 1;
                                    eventController
                                        .eventsDetails
                                        .last
                                        .eventTimeline![index]
                                        .votesCount = eventController
                                            .eventsDetails
                                            .last
                                            .eventTimeline![index]
                                            .votesCount! +
                                        1;
                                  }
                                } else {
                                  log("in else");
                                  PoleAnswers votedAnswer = eventController
                                      .eventsDetails
                                      .last
                                      .eventTimeline![index]
                                      .pollModel!
                                      .poleAnswers!
                                      .where((element) => element.id == id)
                                      .toList()
                                      .first;
                                  votedAnswer.votesCount =
                                      votedAnswer.votesCount! - 1;
                                  votedAnswer.isVoted = 0;
                                  PoleAnswers poleAnswer = eventController
                                      .eventsDetails
                                      .last
                                      .eventTimeline![index]
                                      .pollModel!
                                      .poleAnswers!
                                      .where((element) =>
                                          element.id.toString() ==
                                          pollOption.id)
                                      .toList()
                                      .first;
                                  poleAnswer.votesCount =
                                      poleAnswer.votesCount! + 1;
                                  poleAnswer.isVoted = 1;
                                }
                                eventController.update();
                              },
                            ),
                          );
                        }),
                  ),
                ],
              ),
            if (eventController
                    .eventsDetails.last.eventDetails?.page?.createdBy ==
                Get.find<UserController>().userModel.value.id)
              Positioned(
                  bottom: 20.h,
                  left: 0,
                  right: 16.w,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.end,
                    children: [
                      Container(
                        decoration:
                            BoxDecoration(shape: BoxShape.circle, boxShadow: [
                          CustomBoxShadow.boxShadow(
                              color: AppColors.primary700.withOpacity(
                                0.32,
                              ),
                              blurRadius: 40,
                              spreadRadius: 0,
                              offset: const Offset(0, 12)),
                        ]),
                        child: CommonIconButton(
                          onTap: () {
                            Util().createPostOrPoll(
                                eventController.eventsDetails.last.eventDetails!
                                    .page!.user!.id!,
                                PageTypeEnums.Event,
                                TimelineTypeEnums.EventTimeline);
                          },
                          svg: AppAssets.add,
                          showBorder: false,
                          boxShape: BoxShape.circle,
                          iconSize: 20.h,
                          padding: EdgeInsets.all(18.h),
                          fillColor: AppColors.primary,
                          iconColor: AppColors.white,
                        ),
                      ),
                    ],
                  ))
          ],
        );
      }),
    );
  }
}
