import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/comment_model.dart';

class CommentsController extends GetxController {
  Rx<CommentModel> commentLocaleModel = CommentModel().obs;
  Rx<FocusNode> focusNode = FocusNode().obs;
  RxBool isBottomSheetOpened = false.obs;
  GlobalTimelineModel? globalTimelineModel;

  List<GlobalCommentModel>? commentsListing;
  GlobalPaginationModel? commentsPagination = GlobalPaginationModel();

  CommentsController({required this.globalTimelineModel});

  @override
  void onInit() {
    if (globalTimelineModel != null) {
      log("getting comments");
      getCommentsListingRequest(globalTimelineModel!.id!);
      commentLocaleModel.value.postId = globalTimelineModel!.id!;
    }
    super.onInit();
    ever(isBottomSheetOpened, (value) {
      isBottomSheetOpened.value = value;
    });
  }

  updateCommentLocaleModel(CommentModel commentModel) {
    commentLocaleModel.value = commentModel;
    update();
  }

  updateFocusNode(FocusNode focus) {
    focusNode.value = focus;
  }

  checkBottomSheetStatus() {
    if (Get.isBottomSheetOpen == true) {
      isBottomSheetOpened.value = true;
    } else {
      isBottomSheetOpened.value = false;
    }
  }

  ///function to get news feed listing for home page
  ///
  getCommentsListingRequest(int postId, {bool? updatePage = false}) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await Get.find<CommonApiController>().getCommentsListingRequest(
              postId, updatePage! ? commentsPagination?.currentPage : null);
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          commentsListing ??= [];
          commentsListing!.addAll(List<GlobalCommentModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalCommentModel.fromJson(e))).toList());
        } else {
          commentsListing = List<GlobalCommentModel>.from(generalResponseModel
              ?.data
              .map((e) => GlobalCommentModel.fromJson(e))).toList();
        }
        commentsPagination = generalResponseModel?.globalPaginationModel ??
            GlobalPaginationModel();
      }
    } catch (e) {
      log("Exception in parsing comments data=> ${e.toString()}");
    }
    commentsListing ??= [];
    update();
  }
}
