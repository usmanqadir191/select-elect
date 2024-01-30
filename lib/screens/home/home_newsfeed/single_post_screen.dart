import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/follow_unfollow_data_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/timeline_models/poll_answer_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/news_feed_widgets/comment_widget.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home/home_newsfeed/write_comment.dart';
import 'package:select_elect/screens/home/polls/sampl_poll.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class SinglePostScreen extends StatelessWidget {
  final int profileId;

  SinglePostScreen({
    super.key,
    required this.profileId,
  });

  final GlobalKey<FormState> commentKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommentsController>(builder: (commentsController) {
      return GetBuilder<HomeController>(builder: (homeController) {
        return GetBuilder<MediaPreviewController>(builder: (mediaPreviewController) {
          return AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light.copyWith(
                systemNavigationBarColor: commentsController
                            .commentsHistoryListing[profileId].globalTimelineModel?.commentStatus ==
                        1
                    ? AppColors.background
                    : AppColors.generalDisabled,
                statusBarBrightness: Brightness.dark),
            child: Scaffold(
              resizeToAvoidBottomInset: true,
              backgroundColor: AppColors.background,
              appBar: customAppBar(
                actions: [
                  CommonIconButton(
                    onTap: () {
                      Util.feedPostActionButtonSheet(
                        context,
                        mediaPreviewController.globalTimelineModel!,
                        TimelineTypeEnums.Newsfeed,
                        fromProfile: true,
                        isPoll: mediaPreviewController.globalTimelineModel?.pollModel != null
                            ? true
                            : false,
                      );
                    },
                    svg: AppAssets.menu,
                    showBorder: false,
                    splashRadius: 0.1,
                  ),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                ],
              ),
              body: SizedBox(
                height: Get.height,
                child: SingleChildScrollView(
                  controller: commentsController
                      .commentsHistoryListing[profileId].commentsScrollerController,
                  child: Column(
                    children: [
                      NewsFeedWidget(
                        index: 0,
                        fromProfile: false,
                        showCreatedBy: true,
                        fromPostDetailScreen: true,
                        timelineTypeEnum: TimelineTypeEnums.Newsfeed,
                        globalTimelineModel: mediaPreviewController.globalTimelineModel,
                        title: returnNameForPost(mediaPreviewController.globalTimelineModel?.user),
                        isLiked: mediaPreviewController.globalTimelineModel?.isLiked,
                        captionReadLessOnTap: () {
                          mediaPreviewController.globalTimelineModel?.isExpanded = false;
                          mediaPreviewController.update();
                        },
                        captionReadMoreOnTap: () {
                          mediaPreviewController.globalTimelineModel?.isExpanded = true;
                          mediaPreviewController.update();
                        },
                        likeOnTap: () {
                          if (mediaPreviewController.globalTimelineModel!.isLiked == true) {
                            homeController
                                .unlikeAPost(mediaPreviewController.globalTimelineModel!.id!);
                          } else {
                            homeController
                                .likeAPost(mediaPreviewController.globalTimelineModel!.id!);
                          }
                        },
                        onPageChanged: (int page) {
                          mediaPreviewController.globalTimelineModel?.currentVisibleMedia =
                              page + 1;
                          mediaPreviewController.update();
                        },
                        followOnTap: () async {
                          GeneralResponseModel? response =
                              await Get.find<FollowUnFollowDataController>().followUnFollowOnTap(
                                  mediaPreviewController.globalTimelineModel!.user!,
                                  FollowablePlaces.newsFeedListing,
                                  pageType: PageTypeEnums.Post);
                          if (response?.status?.success == true) {
                            mediaPreviewController.globalTimelineModel!.user?.isFollowed = true;
                            homeController.update();
                          }
                        },
                        onVote: (PollOption pollOption) async {
                          int id = Get.find<HomeController>().findVotedAnswerId(
                              mediaPreviewController.globalTimelineModel!.pollModel!.poleAnswers!);
                          GeneralResponseModel? response = await Get.find<CommonApiController>()
                              .voteOnPoll(
                                  Get.find<UserController>().userModel.value.id!,
                                  mediaPreviewController.globalTimelineModel!.pollModel!.id!,
                                  int.parse(pollOption.id.toString()));
                          if (id == 0) {
                            if (response?.status?.success == true) {
                              PoleAnswers poleAnswer = mediaPreviewController
                                  .globalTimelineModel!.pollModel!.poleAnswers!
                                  .where((element) => element.id.toString() == pollOption.id)
                                  .toList()
                                  .first;
                              poleAnswer.votesCount = poleAnswer.votesCount! + 1;
                              poleAnswer.isVoted = 1;
                              mediaPreviewController.globalTimelineModel!.votesCount =
                                  mediaPreviewController.globalTimelineModel!.votesCount! + 1;
                            }
                          } else {
                            PoleAnswers votedAnswer = mediaPreviewController
                                .globalTimelineModel!.pollModel!.poleAnswers!
                                .where((element) => element.id == id)
                                .toList()
                                .first;
                            votedAnswer.votesCount = votedAnswer.votesCount! - 1;
                            votedAnswer.isVoted = 0;
                            PoleAnswers poleAnswer = mediaPreviewController
                                .globalTimelineModel!.pollModel!.poleAnswers!
                                .where((element) => element.id.toString() == pollOption.id)
                                .toList()
                                .first;
                            poleAnswer.votesCount = poleAnswer.votesCount! + 1;
                            poleAnswer.isVoted = 1;
                          }
                          homeController.update();
                        },
                      ),
                      const CommonDivider(),
                      if (mediaPreviewController.globalTimelineModel?.pollModel == null)
                        Column(
                          children: [
                            if ((mediaPreviewController.globalTimelineModel?.pollModel == null) &&
                                commentsController
                                        .commentsHistoryListing[profileId].commentsListing ==
                                    null)
                              const ListViewShimmer(
                                totalItems: 8,
                              )
                            else if (commentsController
                                    .commentsHistoryListing[profileId].commentsListing?.isEmpty ??
                                false)

                              ///no politician
                              ///found widget
                              SizedBox(
                                height: Get.height * 0.4,
                                child: Align(
                                    alignment: Alignment.center,
                                    child: Padding(
                                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                                      child: const NoDataFound(
                                        title: AppTexts.noCommentsFound,
                                        subTitle: AppTexts.addCommentToThePost,
                                      ),
                                    )),
                              )
                            else
                              ListView.builder(
                                  itemCount: commentsController.commentsHistoryListing[profileId]
                                          .commentsListing?.length ??
                                      0,
                                  shrinkWrap: true,
                                  physics: const NeverScrollableScrollPhysics(),
                                  padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                                  itemBuilder: (context, index) {
                                    return CommentWidget(
                                      index: index,
                                      comments: commentsController
                                          .commentsHistoryListing[profileId].commentsListing,
                                      hasChild: (commentsController
                                                  .commentsHistoryListing[profileId]
                                                  .commentsListing?[index]
                                                  .replies
                                                  ?.isNotEmpty ??
                                              false)
                                          ? true
                                          : false,
                                      comment: commentsController.commentsHistoryListing[profileId]
                                          .commentsListing?[index],
                                    );
                                  })
                          ],
                        )
                    ],
                  ),
                ),
              ),
              bottomNavigationBar: mediaPreviewController.globalTimelineModel?.pollModel == null
                  ? WriteComment(
                      profileId: profileId,
                      commentsController: commentsController,
                      commentKey: commentKey,
                    )
                  : null,
            ),
          );
        });
      });
    });
  }
}
