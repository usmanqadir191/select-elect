import 'dart:io';
import 'package:chewie/chewie.dart';
import 'package:flutter/cupertino.dart';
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
    videoPlayerController =
        VideoPlayerController.networkUrl(Uri.parse(videoURL.value));
    await videoPlayerController?.initialize();
    chewieController = ChewieController(
      videoPlayerController: videoPlayerController!,
      autoPlay: true,
      showOptions: true,
      showControls: true,
      draggableProgressBar: true,
      allowMuting: true,
      allowPlaybackSpeedChanging: true,
      showControlsOnInitialize: true,
      // customControls: Column(
      //   mainAxisAlignment: MainAxisAlignment.end,
      //   children: [
      //     Align(
      //       alignment: Alignment.center,
      //       child: GestureDetector(
      //         onTap: () {
      //           if (chewieController?.isPlaying == true) {
      //             pauseMedia();
      //             update();
      //           } else {
      //             resumeMedia();
      //             update();
      //           }
      //         },
      //         child: SvgDisplayComponent(
      //           iconPath: chewieController?.isPlaying == true
      //               ? AppAssets.pauseIcon
      //               : AppAssets.play,
      //           height: 80.h,
      //           width: 80.w,
      //         ),
      //       ),
      //     ),
      //     Expanded(
      //       child: Container(
      //         width: double.infinity,
      //         decoration: BoxDecoration(
      //             gradient: RadialGradient(colors: [
      //           AppColors.black.withOpacity(0.05),
      //           AppColors.black
      //         ], radius: 0.95)),
      //         child: Column(
      //           mainAxisAlignment: MainAxisAlignment.end,
      //           children: [
      //             Row(
      //               mainAxisAlignment: MainAxisAlignment.spaceBetween,
      //               crossAxisAlignment: CrossAxisAlignment.center,
      //               children: [
      //                 Text(
      //                   "${videoSeekBar.value.current}/${videoSeekBar.value.maximum}",
      //                   style: AppTextStyle.bodySmallBold
      //                       .copyWith(color: AppColors.white),
      //                 ),
      //                 MuteUnMuteWidget(
      //                     onChanged: () {
      //                       if (videoPlayerController!.value.volume == 0.0) {
      //                         unMuteVideo();
      //                       } else {
      //                         unMuteVideo();
      //                       }
      //                     },
      //                     isMuted: videoPlayerController!.value.volume == 0.0
      //                         ? true
      //                         : false)
      //               ],
      //             ),
      //             SeekBarWidget(
      //               buffered: videoSeekBar.value.buffered!,
      //               maximum: videoPlayerController!.value.duration,
      //               currentValue: videoPlayerController!.value.position,
      //               onChanged: (Duration? value) {
      //                 seekPlayerPosition(value ?? const Duration(seconds: 0));
      //               },
      //             )
      //           ],
      //         ),
      //       ),
      //     )
      //   ],
      // ),
      autoInitialize: true,
    );
    isInitialized.value = true;
    update();
  }

  updateFile(File mediaFile) {
    file = mediaFile;
    update();
  }

  disposeVideoControllers() {
    chewieController?.pause();
    update();
  }

  updateUserAboutSeeMore() {
    isSeeMoreAbout.value = !isSeeMoreAbout.value;
    update();
  }

  ///resume media
  ///
  resumeMedia() {
    chewieController!.play();
    update();
  }

  ///resume media
  ///
  pauseMedia() {
    chewieController!.pause();
    update();
  }

  ///mute un mute the video
  ///
  muteVideo() {
    chewieController!.setVolume(0.0);
    update();
  }

  ///mute un mute the video
  ///
  unMuteVideo() {
    chewieController!.setVolume(1.0);
    update();
  }

  ///add listener to player to
  ///keep track of player position
  ///
  videoPlayerListener() {
    chewieController!.addListener(() async {
      print('in listener');
      videoSeekBar.value.buffered = videoSeekBar.value.current;
      videoSeekBar.value.current =
          await chewieController!.videoPlayerController.position;
      videoSeekBar.value.maximum =
          await chewieController!.videoPlayerController.value.duration;
      update();
    });
  }

  ///seek to selected duration of player
  seekPlayerPosition(Duration duration) {
    chewieController!.seekTo(duration);
    videoSeekBar.value.current = duration;
    update();
  }

  ///dispose media controller
  ///
  disposeMedia() {
    videoPlayerController?.dispose();
    chewieController?.videoPlayerController.dispose();
    chewieController?.dispose();
    update();
  }
}
