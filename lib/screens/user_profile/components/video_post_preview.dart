import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/icon_button_with_count.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/video_player_controls/mute_unmute.dart';
import 'package:select_elect/screens/components/video_player_controls/seek_bar.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:video_player/video_player.dart';

import '../../../configs/routes.dart';

class VideoPostPreviewScreen extends StatelessWidget {
  const VideoPostPreviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MediaPreviewController>(builder: (mediaPreviewCon) {
      return WillPopScope(
        onWillPop: () async {
          mediaPreviewCon.disposeMedia();
          mediaPreviewCon.update();
          return true;
        },
        child: AnnotatedRegion<SystemUiOverlayStyle>(
          value: mediaPreviewCon.currentStyle,
          child: Scaffold(
            backgroundColor: AppColors.black,
            body: Stack(
              children: [
                Container(
                  color: AppColors.black.withOpacity(0.8),
                  width: Get.width,
                  height: Get.height,
                  alignment: Alignment.center,
                  child: mediaPreviewCon
                              .videoPlayerController?.value.isInitialized ==
                          true
                      ? GestureDetector(
                          onTap: mediaPreviewCon.showControls.value == false
                              ? () {
                                  mediaPreviewCon.showMediaControls();
                                }
                              : null,
                          child: Container(
                            height: 390.h,
                            width: double.infinity,
                            decoration: BoxDecoration(
                                gradient: RadialGradient(colors: [
                              AppColors.black.withOpacity(0.8),
                              AppColors.black
                            ], radius: 0.65)),
                            child: Stack(
                              children: [
                                VideoPlayer(
                                  mediaPreviewCon.videoPlayerController!,
                                ),
                                if (mediaPreviewCon.showControls.value)
                                  Container(
                                    height: 350.h,
                                    width: double.infinity,
                                    decoration: BoxDecoration(
                                        gradient: RadialGradient(colors: [
                                      AppColors.black.withOpacity(0.05),
                                      AppColors.black
                                    ], radius: 0.95)),
                                    child: Column(
                                      mainAxisAlignment:
                                          MainAxisAlignment.spaceBetween,
                                      children: [
                                        const SizedBox(
                                          height: 100,
                                        ),
                                        GestureDetector(
                                          onTap: () {
                                            if (mediaPreviewCon
                                                    .videoPlayerController!
                                                    .value
                                                    .isPlaying ==
                                                true) {
                                              log("in pause media");
                                              mediaPreviewCon.pauseMedia();
                                            } else {
                                              log("in resume media");
                                              mediaPreviewCon.resumeMedia();
                                            }
                                          },
                                          child: SvgDisplayComponent(
                                            iconPath: mediaPreviewCon
                                                    .checkForPlayOrPauseIcon()
                                                ? AppAssets.pauseIcon
                                                : AppAssets.play,
                                            height: 80.h,
                                            width: 80.w,
                                          ),
                                        ),
                                        Column(
                                          mainAxisAlignment:
                                              MainAxisAlignment.end,
                                          children: [
                                            Padding(
                                              padding: EdgeInsets.symmetric(
                                                  horizontal: 12.w,
                                                  vertical: 6.h),
                                              child: Row(
                                                mainAxisAlignment:
                                                    MainAxisAlignment
                                                        .spaceBetween,
                                                crossAxisAlignment:
                                                    CrossAxisAlignment.center,
                                                children: [
                                                  Text(
                                                    "${formatTheDuration(mediaPreviewCon.videoSeekBar.value.current!)}/${formatTheDuration(mediaPreviewCon.videoSeekBar.value.maximum!)}",
                                                    style: AppTextStyle
                                                        .bodySmallBold
                                                        .copyWith(
                                                            color: AppColors
                                                                .white),
                                                  ),
                                                  MuteUnMuteWidget(
                                                      onChanged: () {
                                                        if (mediaPreviewCon
                                                                .videoPlayerController!
                                                                .value
                                                                .volume ==
                                                            0.0) {
                                                          log("in un mute function");
                                                          mediaPreviewCon
                                                              .unMuteVideo();
                                                        } else {
                                                          log("in mute function");
                                                          mediaPreviewCon
                                                              .muteVideo();
                                                        }
                                                      },
                                                      isMuted: mediaPreviewCon
                                                                  .videoPlayerController!
                                                                  .value
                                                                  .volume ==
                                                              0.0
                                                          ? true
                                                          : false)
                                                ],
                                              ),
                                            ),
                                            SeekBarWidget(
                                              buffered: mediaPreviewCon
                                                  .videoSeekBar.value.buffered!,
                                              maximum: mediaPreviewCon
                                                  .videoSeekBar.value.maximum!,
                                              currentValue: mediaPreviewCon
                                                  .videoSeekBar.value.current!,
                                              onChanged: (Duration? value) {
                                                mediaPreviewCon
                                                    .seekPlayerPosition(value ??
                                                        const Duration(
                                                            seconds: 0));
                                              },
                                            )
                                          ],
                                        ),
                                      ],
                                    ),
                                  )
                              ],
                            ),
                          ),
                        )
                      : const Center(child: CircularProgressIndicator()),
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
                                "Cory Skinner",
                                style: AppTextStyle.bodyNormalBold.copyWith(
                                    fontSize: 14.sp, color: AppColors.white),
                              )
                            ],
                          ),
                          GeneralExpandableText(
                            onTap: () {
                              mediaPreviewCon.updatePostCaptionReadMore();
                            },
                            max: 0.205,
                            expandableTextColor: AppColors.white,
                            actionTextColor: AppColors.white,
                            isExpanded: mediaPreviewCon.isReadMoreCaption.value,
                            text:
                                "is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president"
                                " from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009 Joseph Robinette Biden Jr. (/ˈbaɪdən/ (listen) BY-dən; born November 20, 1942) is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009.",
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
                                countWithUnit: "200k",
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
                                countWithUnit: "200k",
                                color: AppColors.white,
                              ),
                              IconButtonWithCount(
                                textOnTap: () {
                                  Get.toNamed(routePostInfo);
                                },
                                iconWidth: 30.w,
                                iconHeight: 30.h,
                                iconPath: AppAssets.share,
                                countWithUnit: "200k",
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
        ),
      );
    });
  }
}
