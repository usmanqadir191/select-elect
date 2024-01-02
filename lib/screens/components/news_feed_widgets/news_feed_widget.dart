import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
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
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/icon_button_with_count.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/news_feed_widgets/poll_widget.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_caption_widget.dart';
import 'package:select_elect/screens/components/news_feed_widgets/post_media_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/screens/home/polls/sampl_poll.dart';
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
  final bool? showPostUserData, showPostStates;
  final Color? postBgColor;
  final bool? showCreatedBy;

  const NewsFeedWidget(
      {super.key,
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
      this.isLiked = false,
      required this.index,
      required this.timelineTypeEnum,
      this.onVote,
      this.followOnTap,
      this.showPostUserData = true,
      this.showPostStates = true,
      this.postBgColor,
      this.showCreatedBy = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: postBgColor ?? AppColors.background,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.h),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  if (showPostUserData == true)
                    Row(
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
                                  ? goToProfileDetailsFromPosts
                                  : null,
                              child: UserAvatar(
                                radius: 20.h,
                                showCreatedBy: showCreatedBy,
                                imagePath: returnImageForTimelinePosts(
                                        globalTimelineModel!.user!,
                                        globalTimelineModel!.createdBy!,
                                        timelineTypeEnums: timelineTypeEnum) ??
                                    "",
                                errorText: splitFullNameToFirstAndLastName(
                                    title ?? ""),
                                userErrorText:
                                    globalTimelineModel?.user?.page != null &&
                                            globalTimelineModel?.createdBy !=
                                                null
                                        ? splitFullNameToFirstAndLastName(
                                            globalTimelineModel!
                                                    .createdBy!.firstName! +
                                                (globalTimelineModel!
                                                        .createdBy!.lastName ??
                                                    ""))
                                        : null,
                                userImagePath:
                                    globalTimelineModel?.user?.page != null
                                        ? returnImageForPost(
                                            globalTimelineModel?.createdBy)
                                        : null,
                              ),
                            ),
                            WidgetSpacer(
                              width: 8.w,
                            ),
                            Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.center,
                                  mainAxisAlignment: MainAxisAlignment.start,
                                  children: [
                                    GestureDetector(
                                      onTap: fromProfile == false
                                          ? goToProfileDetailsFromPosts
                                          : null,
                                      child: Text(title ?? "@user",
                                          style: AppTextStyle.bodySmallBold),
                                    ),
                                    if (fromProfile != true &&
                                        isShowFollowOnTimeLineCopy(
                                            globalTimelineModel!))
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
                                                color:
                                                    AppColors.generalSecondary),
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
                                                style: AppTextStyle
                                                    .bodySmallBold
                                                    .copyWith(
                                                        color: AppColors
                                                            .secondary500,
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
                                    if (globalTimelineModel?.createdBy !=
                                            null &&
                                        showCreatedBy!)
                                      Text(
                                        globalTimelineModel!
                                                .createdBy!.firstName! +
                                            (globalTimelineModel!
                                                        .createdBy!.lastName !=
                                                    null
                                                ? " ${globalTimelineModel!.createdBy!.lastName ?? ""} • "
                                                : ""),
                                        style: AppTextStyle.captionRegular
                                            .copyWith(
                                                fontSize: 12.sp,
                                                color:
                                                    AppColors.generalSecondary),
                                      ),
                                    Text(
                                      postTimeFormat(globalTimelineModel
                                              ?.updatedAt ??
                                          DateTime.now().toUtc().toString()),
                                      style: AppTextStyle.captionRegular
                                          .copyWith(
                                              fontSize: 12.sp,
                                              color:
                                                  AppColors.generalSecondary),
                                    ),
                                    WidgetSpacer(
                                      width: 4.w,
                                    ),
                                    Container(
                                      height: 3,
                                      width: 3,
                                      decoration: const BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: AppColors.generalSecondary),
                                    ),
                                    WidgetSpacer(
                                      width: 4.w,
                                    ),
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
                        CommonIconButton(
                          onTap: () {
                            Util.feedPostActionButtonSheet(
                              context,
                              globalTimelineModel!,
                              timelineTypeEnum,
                              fromProfile: fromProfile,
                              isPoll: globalTimelineModel?.pollModel != null
                                  ? true
                                  : false,
                            );
                          },
                          svg: AppAssets.menu,
                          showBorder: false,
                          splashRadius: 0.1,
                        )
                      ],
                    ),
                  if (globalTimelineModel?.pollModel != null)
                    Column(
                      children: [
                        WidgetSpacer(
                          height: globalTimelineModel?.user?.page != null
                              ? 4.h
                              : 6.h,
                        ),
                        PollWidget(
                          globalTimelineModel: globalTimelineModel!,
                          onVote: onVote!,
                        ),
                      ],
                    )
                  else
                    Column(
                      children: [
                        if (globalTimelineModel?.description?.isNotEmpty ??
                            false)
                          WidgetSpacer(
                            height: globalTimelineModel?.pollModel != null
                                ? 12.h
                                : 9.h,
                          ),
                        PostCaptionWidget(
                          isIssue:
                              globalTimelineModel?.issueId != null && isIssue!,
                          issue: globalTimelineModel?.issueId != null
                              ? Get.find<IssuesController>()
                                  .getIssueObjectFromIssueId(
                                      globalTimelineModel!.issueId!)
                              : null,
                          description: globalTimelineModel?.description,
                          readLessOnTap: captionReadLessOnTap,
                          isExpanded: globalTimelineModel?.isExpanded,
                          readMoreOnTap: captionReadMoreOnTap,
                        ),
                        if (globalTimelineModel?.postMedia?.isNotEmpty ?? false)
                          WidgetSpacer(
                            height:
                                (globalTimelineModel?.description?.isNotEmpty ??
                                        false)
                                    ? 12.h
                                    : 9.h,
                          ),
                        if (globalTimelineModel?.postMedia?.isNotEmpty ?? false)
                          PostMediaWidget(
                            postMedia: globalTimelineModel!.postMedia!,
                            globalTimelineModel: globalTimelineModel,
                            mediaOnTap: () {
                              Get.put(MediaPreviewController());
                              Get.find<MediaPreviewController>()
                                  .updateGlobalTimelineModel(
                                      globalTimelineModel!);
                              Get.find<MediaPreviewController>().update();
                              Get.toNamed(routeImagePostPreview);
                            },
                            onPageChanged: (int page) {
                              if (pageTypeEnums == null) {
                                Get.find<HomeController>().onPageViewChange(
                                    page, globalTimelineModel);
                              } else if (pageTypeEnums ==
                                  PageTypeEnums.Politician) {
                                Get.find<PoliticianController>()
                                    .onPageViewChange(
                                        page, globalTimelineModel);
                              } else if (pageTypeEnums ==
                                      PageTypeEnums.Political_Party ||
                                  pageTypeEnums == PageTypeEnums.Organization) {
                                Get.find<PartyController>().onPageViewChange(
                                    page, globalTimelineModel);

                                ///TODO of party and organization timeline media page view
                              } else if (pageTypeEnums ==
                                  PageTypeEnums.Business) {
                                // Get.find<VendorController>()
                                //     .onPageViewChange(page, globalTimelineModel);
                                ///TODO of vendor timeline media page view
                              } else if (pageTypeEnums ==
                                  PageTypeEnums.Business) {
                                Get.find<VendorController>().onPageViewChange(
                                    page, globalTimelineModel);

                                ///TODO of vendor timeline media page view
                              } else if (pageTypeEnums == PageTypeEnums.Issue) {
                                Get.find<IssuesController>().onPageViewChange(
                                    page, globalTimelineModel);

                                ///TODO of vendor timeline media page view
                              } else {
                                Get.find<ProfileViewController>()
                                    .onPageViewChange(
                                        page, globalTimelineModel, index);
                              }
                            },
                          ),
                      ],
                    ),
                ],
              ),
            ),
            if (showPostStates == true)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 4.5.w),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconButtonWithCount(
                      iconWidth: 25.w,
                      iconHeight: 22.h,
                      iconPath: isLiked! ? AppAssets.likedSvg : AppAssets.like,
                      countWithUnit:
                          globalTimelineModel?.likesCount?.toString() ?? "0",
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
                          Get.put(CommentsController());
                          Get.find<CommentsController>()
                              .goToCommentsScreen(globalTimelineModel!);
                        },
                        child: IconButtonWithCount(
                          iconWidth: 22.w,
                          iconHeight: 20.h,
                          iconPath: AppAssets.comment,
                          countWithUnit:
                              globalTimelineModel?.commentsCount?.toString() ??
                                  "0",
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
                      textOnTap: () {
                        Get.toNamed(routeSharePost);
                      },
                      iconWidth: 40.w,
                      iconHeight: 38.h,
                      iconPath: AppAssets.share,
                      countWithUnit:
                          globalTimelineModel?.sharesCount?.toString() ?? "0",
                      color: AppColors.generalSecondary,
                    ),
                  ],
                ),
              )
          ],
        ),
      ),
    );
  }

  ///goto profile details
  ///
  goToProfileDetailsFromPosts() {
    if (globalTimelineModel?.user?.pageId == null) {
      Get.put(ProfileViewController());
      Get.find<ProfileViewController>().goToUserDetailsScreen(
          globalTimelineModel!.user!,
          isPublicView: globalTimelineModel!.user!.id !=
                  Get.find<UserController>().userModel.value.id!
              ? true
              : false,
          removeController: true);
    } else if (globalTimelineModel?.user?.page?.pageableType ==
        PageTypeEnums.Politician.name) {
      Get.put(PoliticianController(
          isPrivateView: globalTimelineModel?.user?.page?.createdBy !=
                  Get.find<UserController>().userModel.value.id
              ? true.obs
              : false.obs));

      Get.find<PoliticianController>().goToMyPoliticianDetailScreen(
          globalTimelineModel?.user?.page?.createdBy !=
                  Get.find<UserController>().userModel.value.id
              ? true
              : false,
          globalTimelineModel!.user!.page!.pageableId ?? 0);
    } else if (globalTimelineModel?.user?.page?.pageableType ==
        PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
      Get.find<DiscoverSearchController>().goToPartyDetailsScreen(
        globalTimelineModel!.user!.page!.pageableId!,
        globalTimelineModel!.user!.page!.id!,
        isPrivate: globalTimelineModel!.user!.page!.createdBy !=
                Get.find<UserController>().userModel.value.id!
            ? false
            : true,
      );
    } else if (globalTimelineModel?.user?.page?.pageableType ==
        PageTypeEnums.Organization.name) {
      Get.find<DiscoverSearchController>().goToOrganizationDetailsScreen(
        globalTimelineModel!.user!.page!.pageableId!,
        globalTimelineModel!.user!.page!.id!,
        isPrivate: globalTimelineModel!.user!.page!.createdBy !=
                Get.find<UserController>().userModel.value.id!
            ? false
            : true,
      );
    } else if (globalTimelineModel?.user?.page?.pageableType ==
        PageTypeEnums.Business.name) {
      Get.find<DiscoverSearchController>().goToVendorDetailsScreen(
        globalTimelineModel!.user!.page!.pageableId!,
        globalTimelineModel!.user!.page!.id!,
        isPrivate: globalTimelineModel!.user!.page!.createdBy !=
                Get.find<UserController>().userModel.value.id!
            ? false
            : true,
      );
    }
  }
}
