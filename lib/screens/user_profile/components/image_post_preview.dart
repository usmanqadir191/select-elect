import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/post_statistics_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/icon_button_with_count.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ImagePostPreviewScreen extends StatelessWidget {
  const ImagePostPreviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MediaPreviewController>(builder: (mediaPreviewCon) {
      return AnnotatedRegion<SystemUiOverlayStyle>(
        value: mediaPreviewCon.currentStyle,
        child: Scaffold(
          backgroundColor: Colors.transparent,
          body: Stack(
            children: [
              Column(
                children: [
                  mediaPreviewCon.postDetailsListing.isNotEmpty
                      ? Expanded(
                          child: Container(
                            color: AppColors.black,
                            width: Get.width,
                            height: Get.height,
                            alignment: Alignment.center,
                            child: (mediaPreviewCon.postDetailsListing.last.postMedia?.isNotEmpty ??
                                    false)
                                ? SizedBox(
                                    width: double.infinity,
                                    height: Get.height,
                                    child: PageView(
                                      scrollDirection: Axis.horizontal,
                                      children: mediaPreviewCon.postDetailsListing.last.postMedia!
                                          .map((e) => PhotoView(
                                                imageProvider: NetworkImage(addBaseUrlToImagePath(
                                                    mediaPreviewCon
                                                        .postDetailsListing
                                                        .last
                                                        .postMedia![(mediaPreviewCon
                                                                    .postDetailsListing
                                                                    .last
                                                                    .currentVisibleMedia ??
                                                                1) -
                                                            1]
                                                        .mediaPath!)),
                                              ))
                                          .toList(),
                                      onPageChanged: (int page) {
                                        ///TODO of on page changed
                                      },
                                    ),
                                  )
                                : const Center(
                                    child: Text(""),
                                  ),
                          ),
                        )
                      : const Expanded(
                          child: Center(
                            child: CircularProgressIndicator(
                              color: AppColors.primary,
                            ),
                          ),
                        ),
                ],
              ),
              Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  child: PreferredSize(
                    preferredSize: Size(50.h, Get.width),
                    child: customAppBar(
                      showBackButton: true,
                      backgroundColor: AppColors.black.withOpacity(0.8),
                      backIconColor: AppColors.background,
                      // actions: [
                      //   CommonIconButton(
                      //     onTap: () {
                      //       ///TODO fo preview more vert icon
                      //     },
                      //     svg: AppAssets.menu,
                      //     showBorder: false,
                      //     iconSize: 40.h,
                      //     iconColor: AppColors.white,
                      //   )
                      // ]
                    ),
                  )),
              if (mediaPreviewCon.postDetailsListing.isNotEmpty)
                Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Container(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      color: AppColors.black.withOpacity(0.8),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.end,
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Text(
                                returnNameForPost(mediaPreviewCon.postDetailsListing.last.user),
                                style: AppTextStyle.bodyNormalBold
                                    .copyWith(fontSize: 14.sp, color: AppColors.white),
                              )
                            ],
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.start,
                            children: [
                              Expanded(
                                child: GeneralExpandableText(
                                  onTap: () {
                                    mediaPreviewCon.updatePostCaptionReadMore();
                                  },
                                  lessOnTap: () {
                                    mediaPreviewCon.updatePostCaptionReadMore();
                                  },
                                  max: 0.205,
                                  expandableTextColor: AppColors.white,
                                  actionTextColor: AppColors.white,
                                  isExpanded: mediaPreviewCon.isReadMoreCaption.value,
                                  text: mediaPreviewCon.postDetailsListing.last.description ?? "",
                                ),
                              ),
                            ],
                          ),
                          Align(
                            alignment: Alignment.centerLeft,
                            child: Text(
                              postTimeFormat(mediaPreviewCon.postDetailsListing.last.updatedAt ??
                                  DateTime.now().toUtc().toString()),
                              style: AppTextStyle.captionRegular.copyWith(
                                  fontSize: 12.sp, color: AppColors.white.withOpacity(0.5)),
                            ),
                          ),
                          WidgetSpacer(
                            height: 8.h,
                          ),
                          Divider(
                            thickness: 1.2,
                            height: 8.h,
                            color: AppColors.white.withOpacity(0.5),
                          ),
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceAround,
                            children: [
                              IconButtonWithCount(
                                iconWidth: 22.w,
                                iconHeight: 19.04.h,
                                iconPadding:
                                    EdgeInsets.only(left: 8.w, top: 7.h, right: 8.w, bottom: 5.h),
                                textPadding:
                                    EdgeInsets.only(left: 7.w, top: 7.h, right: 18.w, bottom: 5.h),
                                iconPath: mediaPreviewCon.postDetailsListing.last.isLiked == true
                                    ? AppAssets.likedSvg
                                    : AppAssets.like,
                                countWithUnit: mediaPreviewCon.postDetailsListing.last.likesCount
                                        ?.toString() ??
                                    "0",
                                color: AppColors.white,
                                iconOnTap: () async {
                                  if (mediaPreviewCon.postDetailsListing.last.isLiked == true) {
                                    await Get.find<HomeController>()
                                        .unlikeAPost(mediaPreviewCon.postDetailsListing.last.id!);
                                  } else {
                                    await Get.find<HomeController>()
                                        .likeAPost(mediaPreviewCon.postDetailsListing.last.id!);
                                  }
                                  mediaPreviewCon.update();
                                },
                                textOnTap: () {
                                  Get.put(PostStatisticsController());
                                  Get.find<PostStatisticsController>()
                                      .postLikesCountOnTap(mediaPreviewCon.postDetailsListing.last);
                                  // Get.toNamed(routePostInfo);
                                },
                              ),
                              InkWell(
                                onTap: () {
                                  Get.put(CommentsController());
                                  Get.find<CommentsController>()
                                      .goToCommentsScreen(mediaPreviewCon.postDetailsListing.last);
                                },
                                child: IconButtonWithCount(
                                  iconWidth: 20.w,
                                  iconHeight: 17.04.h,
                                  iconPadding:
                                      EdgeInsets.only(left: 8.w, top: 7.h, right: 8.w, bottom: 5.h),
                                  textPadding: EdgeInsets.only(
                                      left: 7.w, top: 7.h, right: 18.w, bottom: 5.h),
                                  iconPath: AppAssets.comment,
                                  countWithUnit: mediaPreviewCon
                                          .postDetailsListing.last.commentsCount
                                          ?.toString() ??
                                      "0",
                                  color: AppColors.white,
                                ),
                              ),
                              IconButtonWithCount(
                                textOnTap: () {
                                  if (mediaPreviewCon.postDetailsListing.last.status ==
                                      PostPrivacyEnum.public.name) {
                                    Get.find<HomeController>().sharePostDataAssignment(
                                        mediaPreviewCon.postDetailsListing.last,
                                        mediaPreviewCon.postDetailsListing.last.timelineTypeEnums!);
                                    Get.toNamed(routeSharePost);
                                  } else {
                                    Util.showToast(AppTexts.onlyPublicPostShare);
                                  }
                                },
                                iconOnTap: () {
                                  if (mediaPreviewCon.postDetailsListing.last.status ==
                                      PostPrivacyEnum.public.name) {
                                    Get.find<HomeController>().sharePostDataAssignment(
                                        mediaPreviewCon.postDetailsListing.last,
                                        mediaPreviewCon.postDetailsListing.last.timelineTypeEnums ??
                                            TimelineTypeEnums.UserTimeline);
                                    Get.toNamed(routeSharePost);
                                  } else {
                                    Util.showToast(AppTexts.onlyPublicPostShare);
                                  }
                                },
                                iconWidth: 30.w,
                                iconHeight: 30.h,
                                iconPadding:
                                    EdgeInsets.only(left: 8.w, top: 7.h, right: 8.w, bottom: 5.h),
                                textPadding:
                                    EdgeInsets.only(left: 7.w, top: 7.h, right: 18.w, bottom: 5.h),
                                iconPath: AppAssets.share,
                                countWithUnit: mediaPreviewCon.postDetailsListing.last.sharesCount
                                        ?.toString() ??
                                    "0",
                                color: AppColors.white,
                              ),
                            ],
                          ),
                          WidgetSpacer(
                            height:
                                Get.mediaQuery.viewInsets.bottom + Get.mediaQuery.padding.bottom,
                          ),
                        ],
                      ),
                    ))
            ],
          ),
        ),
      );
    });
  }
}
