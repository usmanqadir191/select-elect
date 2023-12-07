import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';
import 'package:select_elect/screens/components/news_feed_widgets/comment_widget.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/util.dart';

class CommentsScreen extends StatelessWidget {
  final int profileId;

  const CommentsScreen({Key? key, required this.profileId}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommentsController>(builder: (commentsController) {
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: SystemUiOverlayStyle.light.copyWith(
            systemNavigationBarColor: commentsController
                        .commentsHistoryListing[profileId]
                        .globalTimelineModel
                        ?.commentStatus ==
                    1
                ? AppColors.background
                : AppColors.generalDisabled,
            statusBarBrightness: Brightness.dark),
        child: Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              showBackButton: true,
              title: AppTexts.comments,
              centerTitle: false,
              actions: [
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w),
                  child: CommonIconButton(
                    svg: AppAssets.menu,
                    onTap: () {},
                    showBorder: false,
                    iconSize: 35.h,
                    splashRadius: 10,
                  ),
                ),
              ]),
          body: AnnotatedRegion<SystemUiOverlayStyle>(
            value: SystemUiOverlayStyle.light.copyWith(
                systemNavigationBarColor: AppColors.generalDisabled,
                statusBarBrightness: Brightness.dark),
            child: SafeArea(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (commentsController
                          .commentsHistoryListing[profileId].commentsListing ==
                      null)
                    const Expanded(
                      child: ListViewShimmer(
                        totalItems: 8,
                      ),
                    )
                  else if (commentsController.commentsHistoryListing[profileId]
                          .commentsListing?.isEmpty ??
                      false)

                    ///no politician
                    ///found widget
                    Expanded(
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
                    Expanded(
                        child: ListView.builder(
                            controller: commentsController
                                .commentsHistoryListing[profileId]
                                .commentsScrollerController,
                            itemCount: commentsController
                                    .commentsHistoryListing[profileId]
                                    .commentsListing
                                    ?.length ??
                                0,
                            padding: EdgeInsets.symmetric(
                                horizontal: 16.w, vertical: 12.h),
                            itemBuilder: (context, index) {
                              return CommentWidget(
                                index: index,
                                comments: commentsController
                                    .commentsHistoryListing[profileId]
                                    .commentsListing,
                                hasChild: (commentsController
                                            .commentsHistoryListing[profileId]
                                            .commentsListing?[index]
                                            .replies
                                            ?.isNotEmpty ??
                                        false)
                                    ? true
                                    : false,
                                comment: commentsController
                                    .commentsHistoryListing[profileId]
                                    .commentsListing?[index],
                              );
                            }))
                ],
              ),
            ),
          ),
          bottomNavigationBar: SafeArea(
            child: GetBuilder<CommentsController>(builder: (commentsCon) {
              return Padding(
                padding: commentsController.commentsHistoryListing[profileId]
                            .globalTimelineModel?.commentStatus ==
                        0
                    ? EdgeInsets.zero
                    : EdgeInsets.only(
                        bottom: MediaQuery.of(context).padding.bottom +
                            MediaQuery.of(context).viewInsets.bottom),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    Container(
                      width: Get.width,
                      padding: EdgeInsets.symmetric(
                          horizontal: 16.w, vertical: 16.h),
                      decoration: BoxDecoration(
                          color: commentsController
                                      .commentsHistoryListing[profileId]
                                      .globalTimelineModel
                                      ?.commentStatus ==
                                  0
                              ? AppColors.generalDisabled
                              : AppColors.background,
                          boxShadow: const [
                            BoxShadow(
                                spreadRadius: 0,
                                blurRadius: 24,
                                offset: Offset(0, -8),
                                color: AppColors.generalBGG)
                          ]),
                      child: commentsController
                                  .commentsHistoryListing[profileId]
                                  .globalTimelineModel
                                  ?.commentStatus ==
                              0
                          ? const Text(AppTexts.commentsTurnedOff)
                          : Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                if (commentsCon
                                        .commentsHistoryListing[profileId]
                                        .commentLocaleModel
                                        .value
                                        .replyingTo !=
                                    null)
                                  Row(
                                    mainAxisAlignment: MainAxisAlignment.start,
                                    mainAxisSize: MainAxisSize.min,
                                    children: [
                                      Text(
                                        AppTexts.replyingTo,
                                        style: AppTextStyle.bodySmallRegular
                                            .copyWith(fontSize: 14.sp),
                                      ),
                                      Text(
                                        " ${commentsCon.commentsHistoryListing[profileId].commentLocaleModel.value.replyingTo ?? ""}",
                                        style: AppTextStyle.bodySmallBold
                                            .copyWith(fontSize: 14.sp),
                                      ),
                                      Container(
                                        height: 2,
                                        width: 2,
                                        margin: EdgeInsets.symmetric(
                                            horizontal: 4.w),
                                        decoration: const BoxDecoration(
                                            shape: BoxShape.circle,
                                            color: AppColors.generalSecondary),
                                      ),
                                      TextButtonWidget(
                                        onTap: () {
                                          commentsCon
                                              .commentsHistoryListing[profileId]
                                              .commentLocaleModel
                                              .value
                                              .isLongPress = false;
                                          commentsCon
                                              .commentsHistoryListing[profileId]
                                              .commentLocaleModel
                                              .value
                                              .isReply = false;
                                          commentsCon
                                              .commentsHistoryListing[profileId]
                                              .commentLocaleModel
                                              .value
                                              .id = null;
                                          commentsCon
                                              .commentsHistoryListing[profileId]
                                              .commentLocaleModel
                                              .value
                                              .replyingTo = null;
                                          commentsCon.update();
                                        },
                                        label: AppTexts.cancel,
                                        textStyle: AppTextStyle.bodySmallBold
                                            .copyWith(
                                                fontSize: 12.sp,
                                                color:
                                                    AppColors.statesError500),
                                      )
                                    ],
                                  ),
                                if (commentsCon
                                        .commentsHistoryListing[profileId]
                                        .commentLocaleModel
                                        .value
                                        .replyingTo !=
                                    null)
                                  WidgetSpacer(
                                    height: 8.h,
                                  ),
                                Row(
                                  crossAxisAlignment: CrossAxisAlignment.end,
                                  children: [
                                    Expanded(
                                      child: CommonTextFieldNewWithLabel(
                                        controller: commentsCon
                                            .commentsHistoryListing[profileId]
                                            .commentTextController,
                                        outerLabelText: "",
                                        onSaved: (v) {},
                                        validator: (v) {
                                          return null;
                                        },
                                        maxLines: 4,
                                        minLines: 1,
                                        autoFocused: commentsCon
                                                    .commentsHistoryListing[
                                                        profileId]
                                                    .commentLocaleModel
                                                    .value
                                                    .isReply ==
                                                true
                                            ? true
                                            : false,
                                        hintText:
                                            "${AppTexts.commentAs} ${Get.find<UserController>().userModel.value.firstName} ${Get.find<UserController>().userModel.value.lastName}",
                                        contentPadding: EdgeInsets.symmetric(
                                            vertical: 8.5.h, horizontal: 16.w),
                                        showLabel: false,
                                        suffixSvg: AppAssets.switchAccount,
                                        suffixOnTap: () {
                                          Util.chooseProfileToCommentFrom();
                                        },
                                        onChanged: (value) {
                                          commentsCon
                                              .commentsHistoryListing[profileId]
                                              .commentLocaleModel
                                              .value
                                              .text = value;
                                          commentsCon.update();
                                        },
                                      ),
                                    ),
                                    WidgetSpacer(
                                      width: 8.w,
                                    ),
                                    CommonIconButton(
                                      svg: AppAssets.send,
                                      onTap: commentsController.isLoading ==
                                              false
                                          ? () async {
                                              commentsCon
                                                      .commentsHistoryListing[
                                                          profileId]
                                                      .commentLocaleModel
                                                      .value
                                                      .userId =
                                                  Get.find<UserController>()
                                                      .userModel
                                                      .value
                                                      .id!;
                                              if (commentsController
                                                      .commentsHistoryListing[
                                                          profileId]
                                                      .commentLocaleModel
                                                      .value
                                                      .id ==
                                                  null) {
                                                if (commentsCon
                                                            .commentsHistoryListing[
                                                                profileId]
                                                            .commentLocaleModel
                                                            .value
                                                            .parentId !=
                                                        null &&
                                                    commentsCon
                                                            .commentsHistoryListing[
                                                                profileId]
                                                            .commentLocaleModel
                                                            .value
                                                            .parentId !=
                                                        0) {
                                                  commentsCon.addAReplyToAComment(
                                                      commentsCon
                                                          .commentsHistoryListing[
                                                              profileId]
                                                          .commentLocaleModel
                                                          .value);
                                                } else {
                                                  commentsController.isLoading =
                                                      true;
                                                  commentsController.update();
                                                  GeneralResponseModel?
                                                      generaLResponse =
                                                      await Get.find<
                                                              HomeController>()
                                                          .addCommentOnTap(commentsCon
                                                              .commentsHistoryListing[
                                                                  profileId]
                                                              .commentLocaleModel
                                                              .value);
                                                  commentsController.isLoading =
                                                      false;
                                                  commentsController.update();
                                                  if (generaLResponse != null) {
                                                    commentsCon
                                                        .commentsHistoryListing[
                                                            profileId]
                                                        .commentTextController
                                                        .clear();
                                                    commentsCon
                                                        .commentsHistoryListing[
                                                            profileId]
                                                        .commentsListing ??= [];
                                                    commentsCon
                                                        .commentsHistoryListing[
                                                            profileId]
                                                        .commentsListing
                                                        ?.insert(
                                                            0,
                                                            GlobalCommentModel
                                                                .fromJson(
                                                                    generaLResponse
                                                                        .data));
                                                    commentsCon
                                                        .commentEffectOnTimelines(
                                                            profileId);
                                                    commentsCon.update();
                                                  }
                                                }
                                              } else {
                                                GeneralResponseModel?
                                                    generaLResponse =
                                                    await commentsController
                                                        .updateCommentRequest(
                                                            commentsCon
                                                                .commentsHistoryListing[
                                                                    profileId]
                                                                .commentLocaleModel
                                                                .value);
                                              }
                                            }
                                          : () {},
                                      showBorder: false,
                                      padding: EdgeInsets.symmetric(
                                          horizontal: 12.w, vertical: 12.h),
                                      fillColor: (commentsCon
                                                      .commentsHistoryListing[
                                                          profileId]
                                                      .commentLocaleModel
                                                      .value
                                                      .text
                                                      ?.isNotEmpty ??
                                                  false) &&
                                              commentsController.isLoading ==
                                                  false
                                          ? AppColors.primary
                                          : AppColors.generalDisabled,
                                      iconColor: (commentsCon
                                                      .commentsHistoryListing[
                                                          profileId]
                                                      .commentLocaleModel
                                                      .value
                                                      .text
                                                      ?.isNotEmpty ??
                                                  false) &&
                                              commentsController.isLoading ==
                                                  false
                                          ? AppColors.white
                                          : AppColors.generalOnDisabled,
                                    )
                                  ],
                                )
                              ],
                            ),
                    ),
                  ],
                ),
              );
            }),
          ),
        ),
      );
    });
  }
}
