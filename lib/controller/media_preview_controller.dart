import 'dart:io';
import 'package:chewie/chewie.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/video_seek_bar.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/video_player_controls/mute_unmute.dart';
import 'package:select_elect/screens/components/video_player_controls/seek_bar.dart';
import 'package:video_player/video_player.dart';

class MediaPreviewController extends GetxController {
  SystemUiOverlayStyle currentStyle = SystemUiOverlayStyle.dark.copyWith(
    statusBarColor: AppColors.black,
    systemNavigationBarColor: AppColors.black,
  );
  Rx<VideoSeekBar> videoSeekBar = VideoSeekBar(
          current: const Duration(seconds: 0),
          buffered: const Duration(seconds: 0),
          maximum: const Duration(seconds: 0))
      .obs;
  ChewieController? chewieController;
  VideoPlayerController? videoPlayerController;
  RxBool isSeeMoreAbout = false.obs;
  RxString imageURL = "".obs;
  RxString videoURL = "".obs;
  File? file;
  RxBool isInitialized = false.obs;

  initializePlayer({isFile = false}) async {
    videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(
        "blob:https://play.vidyard.com/3cfd8d15-4098-4a04-8150-cf0aa316f4c4"));
    await videoPlayerController?.initialize();
    chewieController = ChewieController(
        videoPlayerController: videoPlayerController!,
        draggableProgressBar: true,
        allowMuting: true,
        allowPlaybackSpeedChanging: true,
        showControlsOnInitialize: true,
        customControls: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(),
            Align(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
                  if (videoPlayerController?.value.isPlaying == true) {
                    pauseMedia();
                    update();
                  } else {
                    resumeMedia();
                    update();
                  }
                },
                child: SvgDisplayComponent(
                  iconPath: videoPlayerController!.value.isPlaying == true
                      ? AppAssets.pauseIcon
                      : AppAssets.play,
                  height: 80.h,
                  width: 80.w,
                ),
              ),
            ),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  gradient: RadialGradient(colors: [
                AppColors.black.withOpacity(0.05),
                AppColors.black
              ], radius: 0.95)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "${videoSeekBar.value.current}/${videoSeekBar.value.maximum}",
                        style: AppTextStyle.bodySmallBold
                            .copyWith(color: AppColors.white),
                      ),
                      MuteUnMuteWidget(
                          onChanged: () {
                            if (videoPlayerController!.value.volume == 0.0) {
                              unMuteVideo();
                            } else {
                              muteVideo();
                            }
                          },
                          isMuted: videoPlayerController!.value.volume == 0.0
                              ? true
                              : false)
                    ],
                  ),
                  SeekBarWidget(
                    buffered: videoSeekBar.value.buffered!,
                    maximum: videoSeekBar.value.maximum!,
                    currentValue: videoSeekBar.value.current!,
                    onChanged: (Duration? value) {
                      seekPlayerPosition(value ?? const Duration(seconds: 0));
                    },
                  )
                ],
              ),
            )
          ],
        ),
        autoInitialize: true,
        hideControlsTimer: const Duration(seconds: 4));
    isInitialized.value = true;
    update();
  }

  createChewiePlayer() {
    chewieController = ChewieController(
        videoPlayerController: videoPlayerController!,
        autoPlay: false,
        showOptions: true,
        draggableProgressBar: true,
        allowMuting: true,
        allowPlaybackSpeedChanging: true,
        showControlsOnInitialize: true,
        customControls: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const SizedBox(),
            Align(
              alignment: Alignment.center,
              child: GestureDetector(
                onTap: () {
                  if (videoPlayerController?.value.isPlaying == true) {
                    pauseMedia();
                    update();
                  } else {
                    resumeMedia();
                    update();
                  }
                },
                child: SvgDisplayComponent(
                  iconPath: videoPlayerController!.value.isPlaying == true
                      ? AppAssets.pauseIcon
                      : AppAssets.play,
                  height: 80.h,
                  width: 80.w,
                ),
              ),
            ),
            Container(
              width: double.infinity,
              decoration: BoxDecoration(
                  gradient: RadialGradient(colors: [
                AppColors.black.withOpacity(0.05),
                AppColors.black
              ], radius: 0.95)),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        "${videoSeekBar.value.current}/${videoSeekBar.value.maximum}",
                        style: AppTextStyle.bodySmallBold
                            .copyWith(color: AppColors.white),
                      ),
                      MuteUnMuteWidget(
                          onChanged: () {
                            if (videoPlayerController!.value.volume == 0.0) {
                              unMuteVideo();
                            } else {
                              muteVideo();
                            }
                          },
                          isMuted: videoPlayerController!.value.volume == 0.0
                              ? true
                              : false)
                    ],
                  ),
                  SeekBarWidget(
                    buffered: videoSeekBar.value.buffered!,
                    maximum: videoSeekBar.value.maximum!,
                    currentValue: videoSeekBar.value.current!,
                    onChanged: (Duration? value) {
                      seekPlayerPosition(value ?? const Duration(seconds: 0));
                    },
                  )
                ],
              ),
            )
          ],
        ),
        autoInitialize: true,
        hideControlsTimer: const Duration(seconds: 4));
    isInitialized.value = true;
    update();
  }

  updateFile(File mediaFile) {
    file = mediaFile;
    update();
  }

  updateUserAboutSeeMore() {
    isSeeMoreAbout.value = !isSeeMoreAbout.value;
    update();
  }

  ///resume media
  ///
  resumeMedia() {
    videoPlayerController!.play();
    createChewiePlayer();
    update();
  }

  ///resume media
  ///
  pauseMedia() {
    videoPlayerController!.pause();
    createChewiePlayer();
    update();
  }

  ///mute un mute the video
  ///
  muteVideo() {
    videoPlayerController!.setVolume(0.0);
    createChewiePlayer();
    update();
  }

  ///mute un mute the video
  ///
  unMuteVideo() {
    videoPlayerController!.setVolume(1.0);
    createChewiePlayer();
    update();
  }

  ///add listener to player to
  ///keep track of player position
  ///
  videoPlayerListener() {
    videoPlayerController!.addListener(() async {
      videoSeekBar.value.buffered = videoSeekBar.value.current;
      videoSeekBar.value.current = videoPlayerController!.value.position;
      videoSeekBar.value.maximum = videoPlayerController?.value.duration;
      createChewiePlayer();
      update();
    });
  }

  ///seek to selected duration of player
  seekPlayerPosition(Duration duration) {
    chewieController!.seekTo(duration);
    videoSeekBar.value.current = duration;
    videoSeekBar.value.maximum = videoPlayerController!.value.duration;
    createChewiePlayer();
    update();
  }

  ///dispose media controller
  ///
  disposeMedia() {
    videoPlayerController?.dispose();
    chewieController?.dispose();
    update();
  }
}
