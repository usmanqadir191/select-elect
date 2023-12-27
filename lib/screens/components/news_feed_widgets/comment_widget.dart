import 'package:comment_tree/comment_tree.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/post_statistics_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button_with_count.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class CommentWidget extends StatelessWidget {
  final bool? hasChild;
  final List<GlobalCommentModel>? comments;
  final int? index;
  final GlobalCommentModel? comment;
  final bool? isChild;

  const CommentWidget(
      {Key? key,
      this.hasChild,
      this.comment,
      this.comments,
      this.index = 0,
      this.isChild = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return CommentTreeWidget(
        comments, hasChild == true ? comment!.replies! : [],
        treeThemeData: TreeThemeData(
            lineColor: hasChild == true
                ? AppColors.generalTertiary
                : Colors.transparent,
            lineWidth: 1),
        avatarRoot: (context, data) => PreferredSize(
              preferredSize: isChild! ? Size(30.w, 30.h) : Size(40.w, 40.h),
              child: GestureDetector(
                onTap: () {
                  Get.put(ProfileViewController());
                  Get.find<ProfileViewController>().goToUserDetailsScreen(
                      data![index!].user!,
                      isPublicView: data[index!].user?.id !=
                              Get.find<UserController>().userModel.value.id
                          ? true
                          : false);
                },
                child: UserAvatar(
                  radius: isChild! ? 17.h : 20.h,
                  imagePath: data?[index!].user?.profileImage,
                  errorText: splitFullNameToFirstAndLastName(
                      "${data?[index!].user?.firstName ?? ""} ${data?[index!].user?.lastName ?? "@"}"),
                ),
              ),
            ),
        avatarChild: (context, data) =>
            PreferredSize(preferredSize: Size(0, 32.h), child: const SizedBox()
                // UserAvatar(
                //   radius: 20.h,
                //   imagePath: data.user?.profileImage,
                //   errorText: splitFullNameToFirstAndLastName(
                //       (data.user?.firstName ?? "@") +
                //           " " +
                //           (data.user?.lastName ?? "")),
                // ),
                ),
        contentChild: (context, data) {
          return CommentWidget(
            comment: data,
            comments: [data],
            index: 0,
            isChild: true,
            hasChild: data.replies != null && (data.replies.isNotEmpty ?? false)
                ? true
                : false,
          );
        },
        contentRoot: (context, data) {
          return CommentContent(
              commentModel: comment,
              isChild: isChild,
              id: DateTime.now().microsecondsSinceEpoch.toString());
        });
  }
}

class CommentContent extends StatelessWidget {
  final String? id;
  final bool? isChild;
  final GlobalCommentModel? commentModel;

  const CommentContent(
      {Key? key, this.id, this.commentModel, this.isChild = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CommentsController>(builder: (commentsCon) {
      commentsCon.checkBottomSheetStatus();
      return Column(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          GestureDetector(
            onTap: () {},
            onLongPress: () {
              commentsCon.commentsHistoryListing.last.commentLocaleModel.value
                  .isLongPress = true;
              commentsCon.commentsHistoryListing.last.commentLocaleModel.value
                  .isReply = false;
              commentsCon.update();
              if (commentModel?.createdBy ==
                      Get.find<UserController>().userModel.value.id ||
                  commentsCon.commentsHistoryListing.last.globalTimelineModel
                          ?.userId ==
                      Get.find<UserController>().userModel.value.id) {
                Util.selectedCommentOptionBottomSheet(context, commentModel!,
                    isPublic: false);
              } else {
                Util.selectedCommentOptionBottomSheet(context, commentModel!,
                    isPublic: true);
              }
            },
            child: Container(
              padding: EdgeInsets.all(8.h),
              decoration: BoxDecoration(
                  color: commentsCon.commentsHistoryListing.last
                              .commentLocaleModel.value.id ==
                          id
                      ? AppColors.primary100
                      : AppColors.generalBG1,
                  borderRadius: BorderRadius.circular(kBorderRadius8)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "${commentModel?.user?.firstName ?? "@"} ${commentModel?.user?.lastName ?? "user"}",
                        style: AppTextStyle.bodySmallBold
                            .copyWith(fontSize: 14.sp),
                      ),
                      WidgetSpacer(
                        width: 5.w,
                      ),
                      Container(
                        height: 2,
                        width: 2,
                        decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: AppColors.generalSecondary),
                      ),
                      WidgetSpacer(
                        width: 5.w,
                      ),
                      Text(
                        postTimeFormat(commentModel?.updatedAt?.toString() ??
                            DateTime.now().toUtc().toString()),
                        style: AppTextStyle.captionRegular
                            .copyWith(color: AppColors.generalSecondary),
                      ),
                    ],
                  ),
                  WidgetSpacer(
                    height: 2.h,
                  ),
                  if (commentModel?.status == 0)
                    Row(
                      mainAxisAlignment: MainAxisAlignment.start,
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: [
                        SvgPicture.asset(
                          AppAssets.eyeCross,
                          color: AppColors.generalSecondary,
                          height: 18.33.h,
                          width: 20.01.w,
                        ),
                        WidgetSpacer(
                          width: 4.w,
                        ),
                        Text(
                          AppTexts.commentIsHidden,
                          style: AppTextStyle.bodyNormalRegular.copyWith(
                              fontSize: 16.sp,
                              color: AppColors.generalSecondary),
                        ),
                      ],
                    )
                  else
                    Text(
                      commentModel?.commentText ?? "",
                      style: AppTextStyle.bodyNormalRegular
                          .copyWith(fontSize: 16.sp),
                    )
                ],
              ),
            ),
          ),
          SizedBox(
            height: 35.h,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                IconButtonWithCount(
                  iconWidth: 20.w,
                  iconHeight: 19.04.h,
                  iconPath: commentModel!.isLiked == 1
                      ? AppAssets.likedSvg
                      : AppAssets.like,
                  countWithUnit: commentModel?.likesCount?.toString() ?? "0",
                  color: AppColors.generalSecondary,
                  iconOnTap: () {
                    commentModel!.isLiked == true
                        ? commentsCon.unlikeAComment(
                            commentModel!.id!, commentModel?.parentId)
                        : commentsCon.likeAComment(
                            commentModel!.id!, commentModel?.parentId);
                  },
                  textOnTap: () {
                    Get.put(PostStatisticsController());
                    Get.find<PostStatisticsController>()
                        .commentLikesCountOnTap(commentModel!);
                  },
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    WidgetSpacer(
                      width: 20.w,
                    ),
                    IconButtonWithCount(
                      textOnTap: () {
                        commentsCon.commentsHistoryListing.last
                            .commentLocaleModel.value.isLongPress = false;
                        commentsCon.commentsHistoryListing.last
                            .commentLocaleModel.value.isReply = true;
                        commentsCon.commentsHistoryListing.last
                                .commentLocaleModel.value.parentId =
                            isChild!
                                ? commentModel!.parentId
                                : commentModel!.id!;
                        commentsCon.commentsHistoryListing.last
                                .commentLocaleModel.value.replyingTo =
                            "${commentModel?.user?.firstName ?? ""} ${commentModel?.user?.lastName ?? ""}";
                        commentsCon.update();
                      },
                      iconWidth: 20.w,
                      iconHeight: 17.04.h,
                      iconPath: AppAssets.comment,
                      countWithUnit: AppTexts.reply,
                      color: AppColors.generalSecondary,
                    ),
                  ],
                ),
              ],
            ),
          )
        ],
      );
    });
  }
}
