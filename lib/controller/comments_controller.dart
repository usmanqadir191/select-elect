import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/comment_model.dart';

class CommentsController extends GetxController {
  Rx<CommentModel> commentLocaleModel = CommentModel().obs;
  TextEditingController commentTextController = TextEditingController();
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

  ///like button On tap
  ///
  likeAComment(int commentId, int? parentId) async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().likeRequest(
            PageTypeEnums.Comment.name,
            commentId,
            Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      if (parentId != null && parentId != 0) {
        int? index =
            commentsListing?.indexWhere((element) => element.id == parentId);
        if (index != null && index != -1) {
          int? replyIndex = commentsListing![index]
              .replies
              ?.indexWhere((element) => element.id == commentId);
          if (replyIndex != null && replyIndex != -1) {
            commentsListing?[index].replies![replyIndex].likesCount =
                (commentsListing?[index].replies![replyIndex].likesCount ?? 0) +
                    1;
            commentsListing?[index].replies![replyIndex].isLiked = true;
          }
        }
      } else {
        int? index =
            commentsListing?.indexWhere((element) => element.id == commentId);
        if (index != null && index != -1) {
          commentsListing?[index].likesCount =
              (commentsListing?[index].likesCount ?? 0) + 1;
          commentsListing?[index].isLiked = true;
        }
      }
      update();
    }
  }

  ///un like button On tap
  ///
  unlikeAComment(int commentId, int? parentId) async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().unlikeRequest(
            PageTypeEnums.Comment.name,
            commentId,
            Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      if (parentId != null && parentId != 0) {
        int? index =
            commentsListing?.indexWhere((element) => element.id == parentId);
        if (index != null && index != -1) {
          int? replyIndex = commentsListing![index]
              .replies
              ?.indexWhere((element) => element.id == commentId);
          if (replyIndex != null && replyIndex != -1) {
            commentsListing?[index].replies![replyIndex].likesCount =
                (commentsListing?[index].replies![replyIndex].likesCount ?? 0) -
                    1;
            commentsListing?[index].replies![replyIndex].isLiked = false;
          }
        }
      } else {
        int? index =
            commentsListing?.indexWhere((element) => element.id == commentId);
        if (index != null && index != -1) {
          commentsListing?[index].likesCount =
              (commentsListing?[index].likesCount ?? 0) - 1;
          commentsListing?[index].isLiked = false;
        }
      }
      update();
    }
  }

  ///add reply to a comment
  ///
  addAReplyToAComment(CommentModel commentModel) async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().addCommentRequest(commentModel);
    if (generalResponse?.status?.success == true) {
      int? index = commentsListing
          ?.indexWhere((element) => element.id == commentModel.parentId);
      if (index != null && index != -1) {
        commentsListing?[index].replies ??= [];
        commentsListing?[index]
            .replies!
            .add(GlobalCommentModel.fromJson(generalResponse!.data));
      }
      resetLocalCommentModel();
      update();
    }
  }

  ///reset local comment model
  ///
  resetLocalCommentModel() {
    commentLocaleModel.value.parentId = null;
    commentLocaleModel.value.id = null;
    commentLocaleModel.value.text = null;
    commentLocaleModel.value.commentImage = null;
    commentLocaleModel.value.isLongPress = null;
    commentLocaleModel.value.isReply = null;
    commentLocaleModel.value.replyingTo = null;
    commentTextController.clear();
    update();
  }
}
