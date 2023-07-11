import 'dart:io';

import 'package:chewie/chewie.dart';
import 'package:get/get.dart';
import 'package:video_player/video_player.dart';

class MediaPreviewController extends GetxController {
  VideoPlayerController? videoPlayerController;
  ChewieController? chewieController;
  RxString imageURL = "".obs;
  RxString videoURL = "".obs;
  File? file;
  RxBool isInitialized = false.obs;

  initializePlayer({isFile = false}) {
    videoPlayerController = isFile!
        ? VideoPlayerController.file(file!)
        : VideoPlayerController.networkUrl(Uri.parse(videoURL.value));
    chewieController =
        ChewieController(videoPlayerController: videoPlayerController!)
          ..autoInitialize
          ..autoPlay
          ..allowMuting
          ..allowFullScreen;
    isInitialized.value = true;
    update();
  }

  updateFile(File mediaFile) {
    file = mediaFile;
    update();
  }
}
