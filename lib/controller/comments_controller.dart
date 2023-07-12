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
  }

  updateCommentLocaleModel(CommentModel commentModel) {
    commentLocaleModel.value = commentModel;
    update();
  }

  updateFocusNode(FocusNode focus) {
    focusNode.value = focus;
  }

  bool checkBottomSheetStatus() {
    if (Get.isBottomSheetOpen == true) {
      isBottomSheetOpened.value = true;
      Future.delayed(const Duration(milliseconds: 300), () {
        update();
      });
    } else {
      isBottomSheetOpened.value = true;
      Future.delayed(const Duration(milliseconds: 300), () {
        update();
      });
    }
    return isBottomSheetOpened.value;
  }
}
