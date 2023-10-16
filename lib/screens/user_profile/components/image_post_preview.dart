import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:photo_view/photo_view.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/icon_button_with_count.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../../configs/routes.dart';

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
                  Expanded(
                    child: Container(
                      color: AppColors.black,
                      width: Get.width,
                      height: Get.height,
                      alignment: Alignment.center,
                      child: mediaPreviewCon.globalTimelineModel?.postMedia?[
                                  (mediaPreviewCon.globalTimelineModel
                                              ?.currentVisibleMedia ??
                                          1) -
                                      1] !=
                              null
                          ? PhotoView(
                              imageProvider: NetworkImage(mediaPreviewCon
                                  .globalTimelineModel!
                                  .postMedia![(mediaPreviewCon
                                              .globalTimelineModel
                                              ?.currentVisibleMedia ??
                                          1) -
                                      1]
                                  .mediaPath!),
                            )
                          : PhotoView(
                              imageProvider:
                                  const AssetImage(AppAssets.postImage),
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
                        actions: [
                          CommonIconButton(
                            onTap: () {
                              ///TODO fo preview more vert icon
                            },
                            svg: AppAssets.menu,
                            showBorder: false,
                            iconSize: 40.h,
                            iconColor: AppColors.white,
                          )
                        ]),
                  )),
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
                              returnNameForPost(
                                  mediaPreviewCon.globalTimelineModel?.user,
                                  mediaPreviewCon.globalTimelineModel?.page),
                              style: AppTextStyle.bodyNormalBold.copyWith(
                                  fontSize: 14.sp, color: AppColors.white),
                            )
                          ],
                        ),
                        GeneralExpandableText(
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
                          text: mediaPreviewCon
                                  .globalTimelineModel?.description ??
                              "",
                        ),
                        Align(
                          alignment: Alignment.centerLeft,
                          child: Text(
                            "Jun 23 at 3:05 PM",
                            style: AppTextStyle.captionRegular.copyWith(
                                fontSize: 12.sp,
                                color: AppColors.white.withOpacity(0.5)),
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
                              iconPath: AppAssets.like,
                              countWithUnit: mediaPreviewCon
                                      .globalTimelineModel?.likesCount
                                      ?.toString() ??
                                  "0",
                              color: AppColors.white,
                              textOnTap: () {
                                Get.toNamed(routePostInfo);
                              },
                            ),
                            IconButtonWithCount(
                              textOnTap: () {
                                Get.toNamed(routeCommentsScreen);
                              },
                              iconWidth: 20.w,
                              iconHeight: 17.04.h,
                              iconPath: AppAssets.comment,
                              countWithUnit: mediaPreviewCon
                                      .globalTimelineModel?.commentsCount
                                      ?.toString() ??
                                  "0",
                              color: AppColors.white,
                            ),
                            IconButtonWithCount(
                              textOnTap: () {
                                Get.toNamed(routePostInfo);
                              },
                              iconWidth: 30.w,
                              iconHeight: 30.h,
                              iconPath: AppAssets.share,
                              countWithUnit: mediaPreviewCon
                                      .globalTimelineModel?.sharesCount
                                      ?.toString() ??
                                  "0",
                              color: AppColors.white,
                            ),
                          ],
                        ),
                        WidgetSpacer(
                          height: Get.mediaQuery.viewInsets.bottom +
                              Get.mediaQuery.padding.bottom,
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
