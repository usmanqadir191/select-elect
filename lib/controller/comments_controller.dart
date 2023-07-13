import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/model/local/comment_model.dart';

class CommentsController extends GetxController {
  Rx<CommentModel> commentLocaleModel = CommentModel().obs;
  Rx<FocusNode> focusNode = FocusNode().obs;
  RxBool isBottomSheetOpened = false.obs;

  @override
  void onInit() {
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
}
