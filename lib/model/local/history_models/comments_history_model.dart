import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/comment_model.dart';

class CommentsHistoryModel {
  Rx<CommentModel> commentLocaleModel = CommentModel().obs;
  TextEditingController commentTextController = TextEditingController();
  Rx<FocusNode> focusNode = FocusNode().obs;
  RxBool isBottomSheetOpened = false.obs;
  GlobalTimelineModel? globalTimelineModel;
  List<GlobalCommentModel>? commentsListing;
  int index;
  ScrollController commentsScrollerController = ScrollController();
  GlobalPaginationModel? commentsPagination = GlobalPaginationModel();

  CommentsHistoryModel(
      {required this.commentLocaleModel,
      required this.commentTextController,
      required this.focusNode,
      required this.isBottomSheetOpened,
      this.globalTimelineModel,
      this.commentsListing,
      required this.index,
      required this.commentsScrollerController,
      this.commentsPagination});
}
