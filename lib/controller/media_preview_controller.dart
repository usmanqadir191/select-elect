import 'dart:async';
import 'dart:developer';

import 'package:chewie/chewie.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/local_post_media.dart';
import 'package:select_elect/model/local/video_seek_bar.dart';
import 'package:select_elect/repositories/home_repository.dart';
import 'package:select_elect/utils/util.dart';
import 'package:video_player/video_player.dart';

import 'comments_controller.dart';

class MediaPreviewController extends GetxController
    with GetSingleTickerProviderStateMixin
    implements GetxService {
  SystemUiOverlayStyle currentStyle = SystemUiOverlayStyle.light.copyWith(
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
  List<GlobalTimelineModel> postDetailsListing = [];
  GlobalTimelineModel? globalTimelineModel;
  LocalPostMediaModel? file;
  Timer? timer;
  RxBool isInitialized = false.obs;
  RxBool showControls = true.obs;

  initializePlayer({isFile = false}) async {
    videoPlayerController = VideoPlayerController.networkUrl(Uri.parse(videoURL.value));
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

  ///go to post details screen function
  ///
  goToPostDetailsScreen(int id) async {
    await Get.find<MediaPreviewController>().getPostDetailsRequest(id);
    Get.toNamed(routeImagePostPreview)?.then((value) {
      if (Get.find<MediaPreviewController>().postDetailsListing.isNotEmpty) {
        Get.find<MediaPreviewController>().postDetailsListing.removeLast();
        if (Get.find<MediaPreviewController>().postDetailsListing.isNotEmpty) {
          Get.find<MediaPreviewController>().globalTimelineModel =
              Get.find<MediaPreviewController>().postDetailsListing.last;
        }
      }
      Get.find<MediaPreviewController>().update();
    });
  }

  updateImageUrl(String url) {
    imageURL.value = url;
    update();
  }

  ///update global timeline model
  ///
  updateGlobalTimelineModel(int id, TimelineTypeEnums timelineTypeEnums) async {
    await getPostDetailsRequest(id);
    postDetailsListing.last.timelineTypeEnums = timelineTypeEnums;
    Get.toNamed(routeImagePostPreview)?.then((value) {
      Future.delayed(const Duration(seconds: 1), () {
        if (postDetailsListing.isNotEmpty) {
          postDetailsListing.removeLast();
          update();
        } else {
          Get.delete<MediaPreviewController>();
        }
      });
    });
    update();
  }

  /// go to single post screen from notification only
  updateGlobalTimelineModelForNotification(int id, TimelineTypeEnums timelineTypeEnums,
      {bool fromSinglePostRoute = false}) async {
    await getPostDetailsRequest(id, fromSinglePost: fromSinglePostRoute);
    globalTimelineModel?.timelineTypeEnums = timelineTypeEnums;
    if (globalTimelineModel != null) {
      Get.find<CommentsController>().goToCommentsScreen(globalTimelineModel!, fromSinglePost: true);
      Get.find<CommentsController>().getCommentsListingRequest(id);
      Get.toNamed(routeSinglePostScreen,
              arguments: Get.find<CommentsController>().commentsHistoryListing.length - 1)
          ?.then((value) {
        Future.delayed(const Duration(seconds: 1), () {
          if (postDetailsListing.isEmpty) {
            Get.delete<MediaPreviewController>();
          }
        });
      });
    }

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

  ///get post detail request
  ///
  getPostDetailsRequest(int postId, {bool? fromSinglePost = false}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await HomeRepository().getPostDetailsRepo(postId);
      if (generalResponseModel?.status?.success == true) {
        if (fromSinglePost!) {
          globalTimelineModel = GlobalTimelineModel.fromJson(generalResponseModel?.data);
        } else {
          postDetailsListing.add(GlobalTimelineModel.fromJson(generalResponseModel?.data));
        }
        Util.dismiss();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
        Util.dismiss();
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in get post details request => ${e.toString()}");
    }
    Util.dismiss();
    update();
  }
}
