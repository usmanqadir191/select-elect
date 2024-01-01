import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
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
import 'package:select_elect/screens/components/shimmer/post_shimmer.dart';
import 'package:select_elect/screens/home/polls/sampl_poll.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PoliticianTimeLine extends StatelessWidget {
  final bool? fromProfile;

  const PoliticianTimeLine({super.key, this.fromProfile = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
      return Stack(
        children: [
          if (politicianController.politicianDetailList.last.timelineListing ==
              null)
            const Column(
              children: [
                Expanded(
                  child: NewsFeedListingShimmer(
                    totalCount: 8,
                  ),
                ),
              ],
            )
          else if (politicianController
              .politicianDetailList.last.timelineListing!.isEmpty)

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
                      itemCount: politicianController.politicianDetailList.last
                              .timelineListing?.length ??
                          0,
                      physics: const ClampingScrollPhysics(),
                      shrinkWrap: false,
                      padding: EdgeInsets.zero,
                      controller: politicianController
                          .politicianDetailList.last.timelineScrollController,
                      itemBuilder: (context, index) {
                        return Padding(
                          padding: EdgeInsets.only(bottom: 8.h),
                          child: NewsFeedWidget(
                            index: index,
                            fromProfile: true,
                            timelineTypeEnum:
                                TimelineTypeEnums.PoliticianTimeline,
                            title: returnNameForPost(politicianController
                                .politicianDetailList
                                .last
                                .timelineListing?[index]
                                .createdBy),
                            globalTimelineModel: politicianController
                                .politicianDetailList
                                .last
                                .timelineListing?[index],
                            captionReadMoreOnTap: () {
                              politicianController.readMorePostCaption(
                                  politicianController.politicianDetailList.last
                                      .timelineListing?[index]);
                            },
                            isLiked: politicianController.politicianDetailList
                                .last.timelineListing?[index].isLiked,
                            captionReadLessOnTap: () {
                              politicianController.readLessPostCaption(
                                  politicianController.politicianDetailList.last
                                      .timelineListing?[index]);
                            },
                            likeOnTap: () {
                              politicianController.politicianDetailList.last
                                          .timelineListing?[index].isLiked ==
                                      true
                                  ? Get.find<HomeController>().unlikeAPost(
                                      politicianController.politicianDetailList
                                          .last.timelineListing![index].id!)
                                  : Get.find<HomeController>().likeAPost(
                                      politicianController.politicianDetailList
                                          .last.timelineListing![index].id!);
                            },
                            onVote: (PollOption pollOption) async {
                              int id = Get.find<HomeController>()
                                  .findVotedAnswerId(politicianController
                                      .politicianDetailList
                                      .last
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
                                          politicianController
                                              .politicianDetailList
                                              .last
                                              .timelineListing![index]
                                              .pollModel!
                                              .id!,
                                          int.parse(pollOption.id.toString()));
                              if (id == 0) {
                                if (response?.status?.success == true) {
                                  PoleAnswers poleAnswer = politicianController
                                      .politicianDetailList
                                      .last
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
                                  politicianController
                                      .politicianDetailList
                                      .last
                                      .timelineListing![index]
                                      .votesCount = politicianController
                                          .politicianDetailList
                                          .last
                                          .timelineListing![index]
                                          .votesCount! +
                                      1;
                                }
                              } else {
                                log("in else");
                                PoleAnswers votedAnswer = politicianController
                                    .politicianDetailList
                                    .last
                                    .timelineListing![index]
                                    .pollModel!
                                    .poleAnswers!
                                    .where((element) => element.id == id)
                                    .toList()
                                    .first;
                                votedAnswer.votesCount =
                                    votedAnswer.votesCount! - 1;
                                votedAnswer.isVoted = 0;
                                PoleAnswers poleAnswer = politicianController
                                    .politicianDetailList
                                    .last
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
                              politicianController.update();
                            },
                            pageTypeEnums: PageTypeEnums.Politician,
                          ),
                        );
                      }),
                ),
              ],
            ),
          if (fromProfile!)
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
                              politicianController.politicianDetailList.last
                                  .politicianDetailModel.page!.user!.id!,
                              PageTypeEnums.Politician,
                              TimelineTypeEnums.PoliticianTimeline);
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
