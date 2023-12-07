import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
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

class PartyTimeLine extends StatelessWidget {
  final bool? fromProfile;
  final bool? isPrivateView;

  const PartyTimeLine(
      {super.key, this.fromProfile, this.isPrivateView = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Stack(
        children: [
          if (partyController.timelineListing == null)
            const Column(
              children: [
                Expanded(
                  child: ListViewShimmer(
                    totalItems: 8,
                  ),
                ),
              ],
            )
          else if (partyController.timelineListing!.isEmpty)

            ///no politician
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
                          subTitle: isPrivateView!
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
                      controller: partyController.timelineScrollController,
                      itemCount: partyController.timelineListing?.length ?? 0,
                      physics: const ClampingScrollPhysics(),
                      shrinkWrap: true,
                      padding: EdgeInsets.zero,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 8.h),
                          child: NewsFeedWidget(
                            index: index,
                            fromProfile: true,
                            timelineTypeEnum: TimelineTypeEnums.PartyTimeline,
                            title: returnNameForPost(
                                partyController.timelineListing?[index].user,
                                partyController.timelineListing?[index].page),
                            globalTimelineModel:
                                partyController.timelineListing?[index],
                            isLiked:
                                partyController.timelineListing?[index].isLiked,
                            captionReadMoreOnTap: () {
                              partyController.readMorePostCaption(
                                  partyController.timelineListing?[index]);
                            },
                            captionReadLessOnTap: () {
                              partyController.readLessPostCaption(
                                  partyController.timelineListing?[index]);
                            },
                            likeOnTap: () {
                              partyController.timelineListing?[index].isLiked ==
                                      true
                                  ? Get.find<HomeController>().unlikeAPost(
                                      partyController
                                          .timelineListing![index].id!)
                                  : Get.find<HomeController>().likeAPost(
                                      partyController
                                          .timelineListing![index].id!);
                            },
                            pageTypeEnums: partyController.isParty.isTrue
                                ? PageTypeEnums.Political_Party
                                : PageTypeEnums.Organization,
                            onVote: (PollOption pollOption) async {
                              int id = Get.find<HomeController>()
                                  .findVotedAnswerId(partyController
                                      .timelineListing![index]
                                      .pollModel!
                                      .poleAnswers!);
                              GeneralResponseModel? response =
                                  await Get.find<CommonApiController>()
                                      .voteOnPoll(
                                          Get.find<UserController>()
                                              .userModel
                                              .value
                                              .id!,
                                          partyController
                                              .timelineListing![index]
                                              .pollModel!
                                              .id!,
                                          int.parse(pollOption.id.toString()));
                              if (id == 0) {
                                if (response?.status?.success == true) {
                                  PoleAnswers poleAnswer = partyController
                                      .timelineListing![index]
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
                                  partyController.timelineListing![index]
                                      .votesCount = partyController
                                          .timelineListing![index].votesCount! +
                                      1;
                                }
                              } else {
                                log("in else");
                                PoleAnswers votedAnswer = partyController
                                    .timelineListing![index]
                                    .pollModel!
                                    .poleAnswers!
                                    .where((element) => element.id == id)
                                    .toList()
                                    .first;
                                votedAnswer.votesCount =
                                    votedAnswer.votesCount! - 1;
                                votedAnswer.isVoted = 0;
                                PoleAnswers poleAnswer = partyController
                                    .timelineListing![index]
                                    .pollModel!
                                    .poleAnswers!
                                    .where((element) =>
                                        element.id.toString() == pollOption.id)
                                    .toList()
                                    .first;
                                poleAnswer.votesCount =
                                    poleAnswer.votesCount! + 1;
                                poleAnswer.isVoted = 1;
                              }
                              partyController.update();
                            },
                          ),
                        );
                      }),
                ),
              ],
            ),
          if (isPrivateView!)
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
                          // Get.find<HomeController>()
                          //         .createPostModel
                          //         .value
                          //         .typeId =
                          //     partyController.partyDetail?.page?.user!.id!;
                          // Get.find<HomeController>()
                          //         .createPostModel
                          //         .value
                          //         .pageType =
                          //     partyController.isParty.isTrue
                          //         ? PageTypeEnums.Political_Party
                          //         : PageTypeEnums.Organization;
                          // Get.toNamed(routeCreatePost);
                          Util().createPostOrPoll(
                              partyController.partyDetail!.page!.user!.id!,
                              partyController.isParty.isTrue
                                  ? PageTypeEnums.Political_Party
                                  : PageTypeEnums.Organization,
                              TimelineTypeEnums.PartyTimeline);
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
    });
  }
}
