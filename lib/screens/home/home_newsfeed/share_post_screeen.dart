import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_issue_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/create_post_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/news_feed_widgets/create_post_privacy_widget.dart';
import 'package:select_elect/screens/components/news_feed_widgets/news_feed_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';
import 'package:super_tooltip/super_tooltip.dart';

class SharePostScreen extends StatelessWidget {
  const SharePostScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      GlobalTimelineModel? post = homeController.createPostModel.value.parentPost;
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            title: AppTexts.sharePost,
            centerTitle: false,
            onLeadingTap: () {
              homeController.createPostModel.value = CreatePostModel();
              homeController.update();
              Get.back();
            },
            actions: [
              Row(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.center,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: SizedBox(
                      height: 35.h,
                      child: MainButton(
                        onTap: () {
                          closeKeyBoard(context);
                          homeController.isSharedPostOpen.value = false;
                          homeController.sharePostRequest(homeController.createPostModel.value);
                        },
                        textColor: AppColors.white,
                        isActive: true,
                        titleStyle: AppTextStyle.bodySmallBold.copyWith(
                          color: AppColors.white,
                          height: 0,
                        ),
                        title: AppTexts.share,
                      ),
                    ),
                  ),
                ],
              )
            ]),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              if (post != null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    Text(
                      AppTexts.originalPost,
                      style: AppTextStyle.bodySmallMedium.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                    WidgetSpacer(
                      height: 8.h,
                    ),
                    Container(
                      padding: EdgeInsets.symmetric(vertical: 12.h),
                      decoration: BoxDecoration(
                          color: AppColors.primary100, borderRadius: BorderRadius.circular(8.r)),
                      child: Column(
                        children: [
                          Padding(
                            padding: EdgeInsets.symmetric(horizontal: 16.w),
                            child: InkWell(
                              onTap: () {
                                homeController.isSharedPostOpen.toggle();
                                homeController.update();
                              },
                              child: Row(
                                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                children: [
                                  Flexible(
                                    flex: 8,
                                    child: Row(
                                      children: [
                                        UserAvatar(
                                          radius: 20.r,
                                          showCreatedBy:
                                              homeController.createPostModel.value.showCreatedBy,
                                          imagePath: returnImageForTimelinePosts(
                                              post,
                                              homeController
                                                  .createPostModel.value.parentPostTimeline!),
                                          errorText: splitFullNameToFirstAndLastName(
                                              "${post.user!.firstName!} ${post.user?.lastName ?? ""}"),
                                          userErrorText: post.user?.pageId != null
                                              ? splitFullNameToFirstAndLastName(getTitleOfPoster(
                                                      post,
                                                      homeController.createPostModel.value
                                                          .parentPostTimeline!) ??
                                                  "")
                                              : null,
                                          userImagePath: post.user?.pageId != null
                                              ? getImageForPoster(
                                                  post,
                                                  homeController
                                                      .createPostModel.value.parentPostTimeline!)
                                              : null,
                                        ),
                                        WidgetSpacer(
                                          width: 12.w,
                                        ),
                                        Flexible(
                                          child: Column(
                                            crossAxisAlignment: CrossAxisAlignment.start,
                                            children: [
                                              Text(
                                                returnNameForPost(post.user),
                                                style: AppTextStyle.bodySmallBold,
                                                maxLines: 1,
                                                overflow: TextOverflow.ellipsis,
                                              ),
                                              Row(
                                                children: [
                                                  if (post.user?.pageId != null &&
                                                      homeController
                                                          .createPostModel.value.showCreatedBy!)
                                                    Text(
                                                      "${getTitleOfPoster(post, homeController.createPostModel.value.parentPostTimeline!)!} • ",
                                                      style: AppTextStyle.captionRegular,
                                                    ),
                                                  Text(
                                                    postTimeFormat(post.updatedAt ??
                                                        DateTime.now().toUtc().toString()),
                                                    style: AppTextStyle.captionRegular,
                                                  ),
                                                  Text(" • ", style: AppTextStyle.captionRegular),
                                                  SvgPicture.asset(
                                                    post.status == PostPrivacyEnum.private.name
                                                        ? AppAssets.lock
                                                        : post.status ==
                                                                PostPrivacyEnum.followers.name
                                                            ? AppAssets.personSvg
                                                            : AppAssets.global,
                                                    height: 12.h,
                                                    width: 12.h,
                                                    fit: BoxFit.contain,
                                                    color: AppColors.generalSecondary,
                                                  )
                                                ],
                                              ),
                                            ],
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                  Flexible(
                                    flex: 2,
                                    child: SvgPicture.asset(
                                      AppAssets.angleDown,
                                      height: 16.h,
                                      width: 16.h,
                                    ),
                                  )
                                ],
                              ),
                            ),
                          ),
                          if (homeController.isSharedPostOpen.isTrue)
                            NewsFeedWidget(
                              index: 1,
                              isShare: true,
                              fromProfile: true,
                              isIssue: true,
                              timelineTypeEnum:
                                  homeController.createPostModel.value.parentPostTimeline!,
                              globalTimelineModel: post,
                              showPostStates: false,
                              showPostUserData: false,
                              showCreatedBy: true,
                              postBgColor: AppColors.primary100,
                              title: "Ab",
                              isLiked: false,
                              onPageChanged: (int page) {
                                post.currentVisibleMedia = page + 1;
                                homeController.update();
                              },
                              captionReadLessOnTap: () {
                                homeController.createPostModel.value.parentPost?.isExpanded = false;
                                homeController.update();
                              },
                              captionReadMoreOnTap: () {
                                homeController.createPostModel.value.parentPost?.isExpanded = true;
                                homeController.update();
                              },
                            ),
                        ],
                      ),
                    ),
                  ],
                ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.shareAs,
                    style: AppTextStyle.bodySmallMedium.copyWith(
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              GestureDetector(
                onTap: () async {
                  Util.showLoading(AppTexts.pleaseWait);
                  await Get.find<UserController>().getUserAllPagesRequest();
                  Util.dismiss();
                  Util.chooseAccountForPost();
                },
                child: Container(
                  padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
                  decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(kBorderRadius8),
                      border: Border.all(
                        color: AppColors.generalTertiary,
                      )),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          UserAvatar(
                            radius: 20.r,
                            imagePath: homeController.createPostModel.value.postAs == null
                                ? Get.find<UserController>().userModel.value.profileImage
                                : (homeController.createPostModel.value.postAs?.profileImage ?? ""),
                            errorText: homeController.createPostModel.value.postAs == null
                                ? getFirstLetterOfNames(
                                    Get.find<UserController>().userModel.value.firstName!,
                                    Get.find<UserController>().userModel.value.lastName ?? "")
                                : getFirstLetterOfNames(
                                    homeController.createPostModel.value.postAs?.user?.firstName ??
                                        "",
                                    homeController.createPostModel.value.postAs?.user?.lastName ??
                                        ""),
                          ),
                          WidgetSpacer(
                            width: 16.w,
                          ),
                          Text(
                            homeController.createPostModel.value.postAs == null
                                ? ("${Get.find<UserController>().userModel.value.firstName!} ${Get.find<UserController>().userModel.value.lastName ?? ""}")
                                : homeController.createPostModel.value.postAs?.displayName ?? "",
                            style: AppTextStyle.bodyNormalRegular
                                .copyWith(color: AppColors.generalPrimary, fontSize: 14.sp),
                          )
                        ],
                      ),
                      SvgDisplayComponent(
                        iconPath: AppAssets.arrowForward,
                        height: 14.h,
                        width: 7.17,
                      )
                    ],
                  ),
                ),
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              if (post?.pollModel == null)
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            Text(
                              AppTexts.associateWithIssue,
                              style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                            ),
                            GestureDetector(
                                onTap: () async {
                                  await homeController.toolTipController.showTooltip();
                                },
                                child: SuperTooltip(
                                  popupDirection: TooltipDirection.up,
                                  backgroundColor: AppColors.generalPrimary,
                                  controller: homeController.toolTipController,
                                  sigmaX: 0.0,
                                  sigmaY: 0.0,
                                  barrierColor: Colors.transparent,
                                  shadowColor: Colors.transparent,
                                  borderRadius: 8.r,
                                  arrowLength: 10.h,
                                  arrowTipDistance: 16.h,
                                  arrowBaseWidth: 18.w,
                                  left: 16.w,
                                  right: 56.w,
                                  content: Text(AppTexts.anIssueIsLikeATagToKeepPost,
                                      softWrap: true,
                                      style: AppTextStyle.bodySmallRegular
                                          .copyWith(color: AppColors.white)),
                                  child: Container(
                                      margin: EdgeInsets.symmetric(horizontal: 4.w),
                                      child: SvgPicture.asset(AppAssets.interrogationSvg)),
                                )),
                          ],
                        ),
                        if (homeController.createPostModel.value.pageType != PageTypeEnums.Issue)
                          if (homeController.createPostModel.value.globalIssueModel != null)
                            SizedBox(
                              height: 22.h,
                              width: 22.w,
                              child: IconButton(
                                icon: SvgPicture.asset(AppAssets.cross),
                                onPressed: () {
                                  homeController.createPostModel.value.globalIssueModel = null;
                                  homeController.update();
                                },
                                padding: EdgeInsets.zero,
                              ),
                            )
                      ],
                    ),
                    WidgetSpacer(
                      height: 8.h,
                    ),
                    CommonDropdownFormField(
                      dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                      label: null,
                      isRequired: false,
                      validator: (value) {
                        return simpleValidator(value, null);
                      },
                      hintText: Text(
                        AppTexts.select,
                        style: AppTextStyle.bodyNormalRegular
                            .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                      ),
                      items: (homeController.createPostModel.value.timelineTypeEnum ==
                                      TimelineTypeEnums.IssueTimeline &&
                                  homeController.createPostModel.value.globalIssueModel != null
                              ? [homeController.createPostModel.value.globalIssueModel!]
                              : Get.find<IssuesController>().issuesDropDownListing)
                          .map((value) {
                        return DropdownMenuItem<GlobalIssueModel>(
                          value: value,
                          child: Text(
                            value.title!,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyle.bodyNormalRegular,
                          ),
                        );
                      }).toList(),
                      onChanged: (value) {
                        homeController.createPostModel.value.globalIssueModel = value;
                        homeController.update();
                        return;
                      },
                      onSaved: (value) {
                        homeController.createPostModel.value.globalIssueModel = value;
                        homeController.update();
                        return;
                      },
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                  ],
                ),
              CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.shareYourOpinion,
                hintText: AppTexts.postHintText,
                maxLines: 5,
                initialText: homeController.createPostModel.value.id != null
                    ? homeController.createPostModel.value.postText
                    : null,
                minLines: 4,
                onSaved: (value) {
                  homeController.createPostModel.value.postText = value;
                  homeController.update();
                },
                validator: (value) {
                  return simpleValidator(value, "");
                },
                onChanged: (value) {
                  homeController.createPostModel.value.postText = value;
                  homeController.update();
                },
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.privacy,
                    style: AppTextStyle.bodySmallMedium.copyWith(
                      fontSize: 14.sp,
                    ),
                  ),
                ],
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              const CreatePostPrivacyWidget(),
              WidgetSpacer(
                height: 8.h + MediaQuery.of(context).padding.bottom,
              ),
            ],
          ),
        ),
      );
    });
  }
}
