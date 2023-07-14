import 'dart:io';
import 'package:chewie/chewie.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/model/local/video_seek_bar.dart';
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
    videoPlayerController!.play();
    chewieController!.play();
    update();
  }

  ///resume media
  ///
  pauseMedia() {
    videoPlayerController!.pause();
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
      if (videoPlayerController!.value.position != videoSeekBar.value.current) {
        videoSeekBar.value.buffered = videoSeekBar.value.current;
        videoSeekBar.value.current = await videoPlayerController!.position;
        update();
      }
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
    chewieController?.dispose();
    update();
  }
}
