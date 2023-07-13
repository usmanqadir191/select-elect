import 'dart:io';
import 'package:chewie/chewie.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:video_player/video_player.dart';

class MediaPreviewController extends GetxController {
  SystemUiOverlayStyle currentStyle = SystemUiOverlayStyle.dark.copyWith(
    statusBarColor: AppColors.black,
    systemNavigationBarColor: AppColors.black,
  );
  ChewieController? chewieController;
  RxBool isSeeMoreAbout = false.obs;
  RxString imageURL = "".obs;
  RxString videoURL = "".obs;
  File? file;
  RxBool isInitialized = false.obs;

  initializePlayer({isFile = false}) async {
    chewieController = ChewieController(
      videoPlayerController:
          VideoPlayerController.networkUrl(Uri.parse(videoURL.value)),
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
  }

  updateUserAboutSeeMore() {
    isSeeMoreAbout.value = !isSeeMoreAbout.value;
    update();
  }
}
