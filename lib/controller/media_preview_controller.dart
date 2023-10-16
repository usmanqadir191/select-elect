import 'dart:async';
import 'dart:developer';

import 'package:chewie/chewie.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/local_post_media.dart';
import 'package:select_elect/model/local/video_seek_bar.dart';
import 'package:video_player/video_player.dart';

class MediaPreviewController extends GetxController
    with GetSingleTickerProviderStateMixin
    implements GetxService {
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
  RxBool isReadMoreCaption = false.obs;
  RxString imageURL = "".obs;
  RxString videoURL = "".obs;
  GlobalTimelineModel? globalTimelineModel;
  LocalPostMediaModel? file;
  Timer? timer;
  RxBool isInitialized = false.obs;
  RxBool showControls = true.obs;

  initializePlayer({isFile = false}) async {
    videoPlayerController =
        VideoPlayerController.networkUrl(Uri.parse(videoURL.value));
    await videoPlayerController?.initialize();
    showMediaControls();
    videoPlayerListener();
    isInitialized.value = true;
    update();
  }

  updateFile(LocalPostMediaModel mediaFile) {
    file = mediaFile;
    update();
  }

  ///update global timeline model
  ///
  updateGlobalTimelineModel(GlobalTimelineModel timelinePost) {
    globalTimelineModel = timelinePost;
    update();
  }

  updatePostCaptionReadMore() {
    isReadMoreCaption.value = !isReadMoreCaption.value;
    update();
  }

  ///resume media
  ///
  resumeMedia() {
    videoPlayerController!.play();
    update();
  }

  ///resume media
  ///
  pauseMedia() {
    videoPlayerController!.pause();
    update();
  }

  bool checkForPlayOrPauseIcon() {
    if (videoPlayerController?.value.isPlaying == true) {
      return true;
    } else {
      return false;
    }
  }

  ///mute un mute the video
  ///
  muteVideo() {
    videoPlayerController!.setVolume(0.0);
    update();
  }

  ///mute un mute the video
  ///
  unMuteVideo() {
    videoPlayerController!.setVolume(1.0);
    update();
  }

  ///function to hide controls
  hideMediaControls() {
    showControls.value = false;
    update();
  }

  ///function to show media
  ///controls for 4 seconds
  showMediaControls() {
    showControls.value = true;
    update();
    Future.delayed(const Duration(seconds: 4), () {
      showControls.value = false;
      update();
    });
  }

  ///add listener to player to
  ///keep track of player position
  ///
  videoPlayerListener() {
    videoPlayerController!.addListener(() async {
      log("in listener");
      videoSeekBar.value.current = videoPlayerController!.value.position;
      videoSeekBar.value.maximum = videoPlayerController!.value.duration;
      update();
    });
  }

  ///seek to selected duration of player
  seekPlayerPosition(Duration duration) {
    videoPlayerController!.seekTo(duration);
    videoSeekBar.value.current = duration;
    videoSeekBar.value.maximum = videoPlayerController!.value.duration;
    update();
  }

  ///dispose media controller
  ///
  disposeMedia() {
    videoPlayerController?.dispose();
    update();
  }
}
