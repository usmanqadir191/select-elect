import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/post_statistics_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/poll_answer_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/icon_button_with_count.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/news_feed_widgets/poll_widget.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_caption_widget.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_media_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/screens/home/polls/sampl_poll.dart';
import 'package:select_elect/statisticsReflectionFunctions/profile_details_routing.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class NewsFeedWidget extends StatelessWidget {
  final bool? fromProfile;
  final String? title, issueTxt;
  final bool? isLocked, isIssue, isLiked;
  final Function()? captionReadLessOnTap;
  final Function()? captionReadMoreOnTap;
  final Function()? likeOnTap, followOnTap;
  final GlobalTimelineModel? globalTimelineModel;
  final PageTypeEnums? pageTypeEnums;
  final TimelineTypeEnums timelineTypeEnum;
  final int index;
  final Function(PollOption)? onVote;
  final bool? showPostUserData, showPostStates, fromPostDetailScreen;
  final Color? postBgColor;
  final bool? showCreatedBy;
  final Function()? parentPostOnTap;
  final bool? isShare;

  const NewsFeedWidget({
    super.key,
    this.fromProfile,
    this.title,
    this.isLocked = true,
    this.issueTxt,
    this.isIssue = true,
    this.globalTimelineModel,
    this.captionReadLessOnTap,
    this.captionReadMoreOnTap,
    this.pageTypeEnums,
    this.likeOnTap,
    this.fromPostDetailScreen = false,
    this.isLiked = false,
    required this.index,
    required this.timelineTypeEnum,
    this.onVote,
    this.followOnTap,
    this.showPostUserData = true,
    this.showPostStates = true,
    this.postBgColor,
    this.showCreatedBy = false,
    this.parentPostOnTap,
    this.isShare = false,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: showPostStates! ? null : parentPostOnTap,
      child: Container(
        decoration: BoxDecoration(
            color: postBgColor ?? AppColors.background,
            borderRadius: BorderRadius.circular(8.r),
            border: showPostStates == false && isShare == false
                ? Border.all(color: AppColors.generalTertiary)
                : null),
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  if (showPostUserData == true)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              GestureDetector(
                                onTap: fromProfile == false
                                    ? () {
                                        ProfileDetailsRouting().goToProfileDetailsFromPosts(
                                            globalTimelineModel!.user!);
                                      }
                                    : null,
                                child: UserAvatar(
                                  radius: 20.h,
                                  showCreatedBy: showCreatedBy,
                                  imagePath: returnImageForTimelinePosts(
                                      globalTimelineModel!, timelineTypeEnum),
                                  errorText: splitFullNameToFirstAndLastName(title ?? ""),
                                  userErrorText: globalTimelineModel?.user?.pageId != null ||
                                          (timelineTypeEnum != TimelineTypeEnums.UserTimeline &&
                                              timelineTypeEnum != TimelineTypeEnums.Newsfeed)
                                      ? splitFullNameToFirstAndLastName(getTitleOfPoster(
                                              globalTimelineModel!, timelineTypeEnum) ??
                                          "")
                                      : null,
                                  userImagePath: globalTimelineModel?.user?.pageId != null ||
                                          (timelineTypeEnum != TimelineTypeEnums.UserTimeline &&
                                              timelineTypeEnum != TimelineTypeEnums.Newsfeed)
                                      ? getImageForPoster(globalTimelineModel!, timelineTypeEnum)
                                      : null,
                                ),
                              ),
                              WidgetSpacer(
                                width: 8.w,
                              ),
                              Column(
                                mainAxisSize: MainAxisSize.min,
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Row(
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    children: [
                                      GestureDetector(
                                        onTap: fromProfile == false
                                            ? () {
                                                ProfileDetailsRouting().goToProfileDetailsFromPosts(
                                                    globalTimelineModel!.user!);
                                              }
                                            : null,
                                        child: Text(title ?? "@user",
                                            style: AppTextStyle.bodySmallBold),
                                      ),
                                      if (fromProfile != true &&
                                          isShowFollowOnTimeLineCopy(globalTimelineModel!))
                                        Row(
                                          children: [
                                            WidgetSpacer(
                                              width: 5.w,
                                            ),
                                            Container(
                                              height: 3,
                                              width: 3,
                                              decoration: const BoxDecoration(
                                                  shape: BoxShape.circle,
                                                  color: AppColors.generalSecondary),
                                            ),
                                            WidgetSpacer(
                                              width: 5.w,
                                            ),
                                            Material(
                                              color: Colors.transparent,
                                              child: InkWell(
                                                onTap: followOnTap,
                                                child: Text(
                                                  AppTexts.follow,
                                                  style: AppTextStyle.bodySmallBold.copyWith(
                                                      color: AppColors.secondary500,
                                                      fontSize: 14.sp),
                                                ),
                                              ),
                                            )
                                          ],
                                        ),
                                    ],
                                  ),
                                  Row(
                                    mainAxisSize: MainAxisSize.min,
                                    crossAxisAlignment: CrossAxisAlignment.center,
                                    children: [
                                      if (globalTimelineModel?.user?.pageId != null &&
                                              showCreatedBy! ||
                                          (timelineTypeEnum != TimelineTypeEnums.UserTimeline &&
                                              timelineTypeEnum != TimelineTypeEnums.Newsfeed))
                                        Text(
                                          "${getTitleOfPoster(globalTimelineModel!, timelineTypeEnum)!} • ",
                                          style: AppTextStyle.captionRegular.copyWith(
                                              fontSize: 12.sp, color: AppColors.generalSecondary),
                                        ),
                                      Text(
                                        postTimeFormat(globalTimelineModel?.createdAt ??
                                            DateTime.now().toUtc().toString()),
                                        style: AppTextStyle.captionRegular.copyWith(
                                            fontSize: 12.sp, color: AppColors.generalSecondary),
                                      ),
                                      Text(" • ",
                                          style: AppTextStyle.captionRegular.copyWith(
                                              fontSize: 12.sp, color: AppColors.generalSecondary)),
                                      SvgDisplayComponent(
                                        iconPath: globalTimelineModel?.status ==
                                                PostPrivacyEnum.private.name
                                            ? AppAssets.lock
                                            : globalTimelineModel?.status ==
                                                    PostPrivacyEnum.followers.name
                                                ? AppAssets.personSvg
                                                : AppAssets.global,
                                        height: 12.h,
                                        width: 12.w,
                                        color: AppColors.generalSecondary,
                                      )
                                    ],
                                  )
                                ],
                              ),
                            ],
                          ),
                          if (showPostStates == true)
                            if (fromPostDetailScreen == false)
                              CommonIconButton(
                                onTap: () {
                                  Util.feedPostActionButtonSheet(
                                    context,
                                    globalTimelineModel!,
                                    timelineTypeEnum,
                                    fromProfile: fromProfile,
                                    isPoll: globalTimelineModel?.pollModel != null ? true : false,
                                  );
                                },
                                svg: AppAssets.menu,
                                showBorder: false,
                                splashRadius: 0.1,
                              )
                        ],
                      ),
                    ),
                  if (showPostStates == true)
                    Divider(
                      height: 18.h,
                      thickness: 1,
                      color: AppColors.generalPlaceHolder.withOpacity(0.3),
                    ),
                  if (globalTimelineModel?.pollModel != null)
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: PollWidget(
                        globalTimelineModel: globalTimelineModel!,
                        onVote: onVote ?? (v) {},
                      ),
                    )
                  else
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Column(
                        mainAxisSize: MainAxisSize.min,
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          PostCaptionWidget(
                            isIssue: globalTimelineModel?.issueId != null && isIssue!,
                            issue: globalTimelineModel?.issueId != null
                                ? Get.find<IssuesController>()
                                    .getIssueObjectFromIssueId(globalTimelineModel!.issueId!)
                                : null,
                            description: globalTimelineModel?.description,
                            readLessOnTap: captionReadLessOnTap,
                            isExpanded: globalTimelineModel?.isExpanded,
                            readMoreOnTap: captionReadMoreOnTap,
                          ),
                          if (globalTimelineModel?.parentPost != null)
                            returnParentPost(globalTimelineModel!),
                          if (globalTimelineModel?.postMedia?.isNotEmpty ?? false)
                            Padding(
                              padding: EdgeInsets.only(top: 12.h),
                              child: PostMediaWidget(
                                postMedia: globalTimelineModel!.postMedia!,
                                globalTimelineModel: globalTimelineModel,
                                mediaOnTap: () {
                                  if (showPostStates!) {
                                    Get.put(MediaPreviewController());
                                    Get.find<MediaPreviewController>().updateGlobalTimelineModel(
                                        globalTimelineModel!.id!, timelineTypeEnum);
                                    Get.find<MediaPreviewController>().update();
                                  }
                                },
                                onPageChanged: (int page) {
                                  if (pageTypeEnums == null) {
                                    Get.find<HomeController>()
                                        .onPageViewChange(page, globalTimelineModel);
                                  } else if (pageTypeEnums == PageTypeEnums.Politician) {
                                    Get.find<PoliticianController>()
                                        .onPageViewChange(page, globalTimelineModel);
                                  } else if (pageTypeEnums == PageTypeEnums.Political_Party ||
                                      pageTypeEnums == PageTypeEnums.Organization) {
                                    Get.find<PartyController>()
                                        .onPageViewChange(page, globalTimelineModel);

                                    ///TODO of party and organization timeline media page view
                                  } else if (pageTypeEnums == PageTypeEnums.Event) {
                                    Get.find<EventController>()
                                        .onPageViewChange(page, globalTimelineModel);

                                    ///TODO of vendor timeline media page view
                                  } else if (pageTypeEnums == PageTypeEnums.Business) {
                                    Get.find<VendorController>()
                                        .onPageViewChange(page, globalTimelineModel);

                                    ///TODO of vendor timeline media page view
                                  } else if (pageTypeEnums == PageTypeEnums.Issue) {
                                    Get.find<IssuesController>()
                                        .onPageViewChange(page, globalTimelineModel);
                                  } else {
                                    Get.find<ProfileViewController>()
                                        .onPageViewChange(page, globalTimelineModel, index);
                                  }
                                },
                              ),
                            ),
                        ],
                      ),
                    ),
                ],
              ),
              if (showPostStates == true)
                Padding(
                  padding: EdgeInsets.only(left: 4.5.w, right: 4.5.w, top: 10.h),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      IconButtonWithCount(
                        iconWidth: 25.w,
                        iconHeight: 22.h,
                        iconPath: isLiked! ? AppAssets.likedSvg : AppAssets.like,
                        countWithUnit: globalTimelineModel?.likesCount?.toString() ?? "0",
                        color: AppColors.generalSecondary,
                        textOnTap: () {
                          Get.put(PostStatisticsController());
                          Get.find<PostStatisticsController>()
                              .postLikesCountOnTap(globalTimelineModel!);
                        },
                        iconOnTap: likeOnTap,
                      ),
                      WidgetSpacer(
                        width: 20.w,
                      ),
                      if (globalTimelineModel?.pollModel == null)
                        GestureDetector(
                          onTap: () {
                            Future.delayed(const Duration(milliseconds: 500), () {
                              Get.put(CommentsController());
                              Get.find<CommentsController>()
                                  .goToCommentsScreen(globalTimelineModel!);
                            });
                          },
                          child: IconButtonWithCount(
                            iconWidth: 22.w,
                            iconHeight: 20.h,
                            iconPath: AppAssets.comment,
                            countWithUnit: globalTimelineModel?.commentsCount?.toString() ?? "0",
                            color: AppColors.generalSecondary,
                          ),
                        )
                      else
                        const SizedBox(),
                      if (globalTimelineModel?.pollModel == null)
                        WidgetSpacer(
                          width: 20.w,
                        ),
                      IconButtonWithCount(
                        iconOnTap: () {
                          if (globalTimelineModel?.status == PostPrivacyEnum.public.name) {
                            Get.find<HomeController>()
                                .sharePostDataAssignment(globalTimelineModel, timelineTypeEnum);
                            Get.toNamed(routeSharePost);
                          } else {
                            Util.showToast(AppTexts.onlyPublicPostShare);
                          }
                        },
                        textOnTap: () {
                          Get.put(PostStatisticsController());
                          Get.find<PostStatisticsController>()
                              .postSharesCountOnTap(globalTimelineModel!);
                        },
                        iconWidth: 40.w,
                        iconHeight: 38.h,
                        iconPath: AppAssets.share,
                        countWithUnit: globalTimelineModel?.sharesCount?.toString() ?? "0",
                        color: AppColors.generalSecondary,
                      ),
                    ],
                  ),
                )
            ],
          ),
        ),
      ),
    );
  }

  returnParentPost(GlobalTimelineModel globalTimelineModel) {
    return Padding(
      padding: EdgeInsets.only(bottom: 3.h, top: 12.h),
      child: NewsFeedWidget(
        index: index,
        fromProfile: true,
        showCreatedBy: true,
        timelineTypeEnum: TimelineTypeEnums.Newsfeed,
        globalTimelineModel: globalTimelineModel.parentPost!,
        title: returnNameForPost(globalTimelineModel.parentPost!.user),
        isLiked: globalTimelineModel.parentPost!.isLiked,
        captionReadLessOnTap: () {
          globalTimelineModel.parentPost!.isExpanded = false;
          Get.find<HomeController>().update();
        },
        captionReadMoreOnTap: () {
          globalTimelineModel.parentPost!.isExpanded = true;
          Get.find<HomeController>().update();
        },
        onVote: (PollOption pollOption) async {
          int id = Get.find<HomeController>()
              .findVotedAnswerId(globalTimelineModel.parentPost!.pollModel!.poleAnswers!);
          GeneralResponseModel? response = await Get.find<CommonApiController>().voteOnPoll(
              Get.find<UserController>().userModel.value.id!,
              globalTimelineModel.parentPost!.pollModel!.id!,
              int.parse(pollOption.id.toString()));
          if (id == 0) {
            if (response?.status?.success == true) {
              log("iin if");
              PoleAnswers poleAnswer = globalTimelineModel.parentPost!.pollModel!.poleAnswers!
                  .where((element) => element.id.toString() == pollOption.id)
                  .toList()
                  .first;
              poleAnswer.votesCount = poleAnswer.votesCount! + 1;
              poleAnswer.isVoted = 1;
              globalTimelineModel.parentPost!.votesCount =
                  globalTimelineModel.parentPost!.votesCount! + 1;
            }
          } else {
            log("in else");
            PoleAnswers votedAnswer = globalTimelineModel.parentPost!.pollModel!.poleAnswers!
                .where((element) => element.id == id)
                .toList()
                .first;
            votedAnswer.votesCount = votedAnswer.votesCount! - 1;
            votedAnswer.isVoted = 0;
            PoleAnswers poleAnswer = globalTimelineModel.parentPost!.pollModel!.poleAnswers!
                .where((element) => element.id.toString() == pollOption.id)
                .toList()
                .first;
            poleAnswer.votesCount = poleAnswer.votesCount! + 1;
            poleAnswer.isVoted = 1;
          }
          Get.find<HomeController>().update();
        },
        showPostStates: false,
      ),
    );
  }
}
