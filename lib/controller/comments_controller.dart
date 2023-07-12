import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/model/local/comment_model.dart';

class CommentsController extends GetxController {
  Rx<CommentModel> commentLocaleModel = CommentModel().obs;
  Rx<FocusNode> focusNode = FocusNode().obs;

  @override
  void onInit() {
    // TODO: implement onInit
    super.onInit();
  }

  updateCommentLocaleModel(CommentModel commentModel) {
    commentLocaleModel.value = commentModel;
    update();
  }

  updateFocusNode(FocusNode focus) {
    focusNode.value = focus;
  }
}
