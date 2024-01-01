import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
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
import 'package:select_elect/screens/components/shimmer/post_shimmer.dart';
import 'package:select_elect/screens/home/polls/sampl_poll.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class BusinessTimeLine extends StatelessWidget {
  final bool? fromProfile;

  const BusinessTimeLine({super.key, this.fromProfile = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (businessController) {
      return Container(
        color: AppColors.generalBG1,
        child: Stack(
          children: [
            if (businessController.timelinePosts == null)
              const Column(
                children: [
                  Expanded(
                    child: NewsFeedListingShimmer(
                      totalCount: 8,
                    ),
                  ),
                ],
              )
            else if (businessController.timelinePosts!.isEmpty)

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
                        controller: businessController.timelineScrollController,
                        itemCount:
                            businessController.timelinePosts?.length ?? 0,
                        physics: const ClampingScrollPhysics(),
                        shrinkWrap: false,
                        padding: EdgeInsets.zero,
                        itemBuilder: (context, index) {
                          return Padding(
                            padding: EdgeInsets.only(bottom: 8.h),
                            child: NewsFeedWidget(
                              index: index,
                              fromProfile: true,
                              timelineTypeEnum:
                                  TimelineTypeEnums.BusinessTimeline,
                              title: returnNameForPost(businessController
                                  .timelinePosts?[index].createdBy),
                              globalTimelineModel:
                                  businessController.timelinePosts?[index],
                              captionReadMoreOnTap: () {
                                businessController.readMorePostCaption(
                                    businessController.timelinePosts?[index]);
                              },
                              isLiked: businessController
                                  .timelinePosts?[index].isLiked,
                              captionReadLessOnTap: () {
                                businessController.readLessPostCaption(
                                    businessController.timelinePosts?[index]);
                              },
                              likeOnTap: () {
                                businessController
                                            .timelinePosts?[index].isLiked ==
                                        true
                                    ? Get.find<HomeController>().unlikeAPost(
                                        businessController
                                            .timelinePosts![index].id!)
                                    : Get.find<HomeController>().likeAPost(
                                        businessController
                                            .timelinePosts![index].id!);
                              },
                              pageTypeEnums: PageTypeEnums.Business,
                              onVote: (PollOption pollOption) async {
                                int id = Get.find<HomeController>()
                                    .findVotedAnswerId(businessController
                                        .timelinePosts![index]
                                        .pollModel!
                                        .poleAnswers!);
                                GeneralResponseModel? response =
                                    await Get.find<CommonApiController>()
                                        .voteOnPoll(
                                            Get.find<UserController>()
                                                .userModel
                                                .value
                                                .id!,
                                            businessController
                                                .timelinePosts![index]
                                                .pollModel!
                                                .id!,
                                            int.parse(
                                                pollOption.id.toString()));
                                if (id == 0) {
                                  if (response?.status?.success == true) {
                                    log("iin if");
                                    PoleAnswers poleAnswer = businessController
                                        .timelinePosts![index]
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
                                    businessController.timelinePosts![index]
                                        .votesCount = businessController
                                            .timelinePosts![index].votesCount! +
                                        1;
                                  }
                                } else {
                                  log("in else");
                                  PoleAnswers votedAnswer = businessController
                                      .timelinePosts![index]
                                      .pollModel!
                                      .poleAnswers!
                                      .where((element) => element.id == id)
                                      .toList()
                                      .first;
                                  votedAnswer.votesCount =
                                      votedAnswer.votesCount! - 1;
                                  votedAnswer.isVoted = 0;
                                  PoleAnswers poleAnswer = businessController
                                      .timelinePosts![index]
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
                                businessController.update();
                              },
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
                                businessController
                                    .vendorOrBusinessDetail!.page!.user!.id!,
                                PageTypeEnums.Business,
                                TimelineTypeEnums.BusinessTimeline);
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
        ),
      );
    });
  }
}
