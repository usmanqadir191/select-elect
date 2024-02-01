import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/comment_model.dart';
import 'package:select_elect/model/local/history_models/comments_history_model.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/utils/util.dart';

class CommentsController extends GetxController {
  List<CommentsHistoryModel> commentsHistoryListing = [];
  List<GlobalCommentModel> formattedComments = [];
  bool? isLoading = false;
  bool isLoadingMoreData = false;
  final GlobalKey<FormState> commentForKey = GlobalKey();

  CommentsController();

  updateCommentLocaleModel(CommentModel commentModel) {
    commentsHistoryListing.last.commentLocaleModel.value = commentModel;
    update();
  }

  updateFocusNode(FocusNode focus) {
    commentsHistoryListing.last.focusNode.value = focus;
  }

  checkBottomSheetStatus() {
    if (Get.isBottomSheetOpen == true) {
      commentsHistoryListing.last.isBottomSheetOpened.value = true;
    } else {
      commentsHistoryListing.last.isBottomSheetOpened.value = false;
    }
  }

  goToCommentsScreen(GlobalTimelineModel globalTimelineModel, {bool? fromSinglePost = false}) {
    CommentsHistoryModel commentsHistoryModel = CommentsHistoryModel(
        globalTimelineModel: globalTimelineModel,
        commentLocaleModel: CommentModel(
          postId: globalTimelineModel.id!,
          userId: Get.find<UserController>().userModel.value.id!,
        ).obs,
        index: commentsHistoryListing.isEmpty ? 0 : commentsHistoryListing.length,
        commentTextController: TextEditingController(),
        focusNode: FocusNode().obs,
        isBottomSheetOpened: false.obs,
        commentsPagination: GlobalPaginationModel(),
        commentsScrollerController: ScrollController());
    commentsHistoryListing.add(commentsHistoryModel);
    addListenerToCommentsScrolling(globalTimelineModel.id!);
    // getCommentsListingRequest(globalTimelineModel.id!);
    if (fromSinglePost == false) {
      getCommentsListingRequest(globalTimelineModel.id!);
      Get.toNamed(routeCommentsScreen, arguments: commentsHistoryListing.length - 1)?.then((value) {
        Future.delayed(const Duration(seconds: 1), () {
          commentsHistoryListing.last.commentsScrollerController.dispose();
          commentsHistoryListing.last.commentTextController.clear();
          commentsHistoryListing.last.commentTextController.dispose();
          commentsHistoryListing.removeLast();
          if (commentsHistoryListing.isEmpty) {
            Get.delete<CommentsController>();
          }
        });
      });
    } else {
      log("---------------hereee");
    }

    update();
  }

  ///adding scrolling listener to comments listing
  ///listing scroll controller
  ///
  addListenerToCommentsScrolling(int postId) {
    commentsHistoryListing.last.commentsScrollerController.addListener(() {
      if (commentsHistoryListing.last.commentsScrollerController.position.maxScrollExtent ==
          commentsHistoryListing.last.commentsScrollerController.position.pixels) {
        if (commentsHistoryListing.last.commentsPagination!.currentPage! <
            commentsHistoryListing.last.commentsPagination!.lastPage!) {
          getCommentsListingRequest(postId, updatePage: true);
        }
      }
    });
  }

  ///add comment to listing locally
  ///
  addNewCommentToListing(int profileId, int postId, GeneralResponseModel response) {
    commentsHistoryListing[profileId].commentTextController.clear();
    commentsHistoryListing.every((element) {
      if (element.globalTimelineModel?.id == postId) {
        element.commentsListing ??= [];
        element.commentsListing?.add(GlobalCommentModel.fromJson(response.data));
        update();
      }
      return true;
    });
  }

  ///add new reply to replies listing locally
  ///
  addNewReplyToListing(int profileId, int postId, GeneralResponseModel response) {
    commentsHistoryListing[profileId].commentTextController.clear();
    commentsHistoryListing.every((element) {
      if (element.globalTimelineModel?.id == postId) {
        element.commentsListing?.every((element) {
          if (element.id == GlobalCommentModel.fromJson(response.data).parentId) {
            element.replies ??= [];
            element.replies?.add(GlobalCommentModel.fromJson(response.data));
            update();
          }
          return true;
        });
      }
      return true;
    });
  }

  ///function to get comments listing on post
  ///
  getCommentsListingRequest(int postId, {bool? updatePage = false}) async {
    try {
      if (updatePage!) {
        isLoadingMoreData = true;
        update();
      }
      GeneralResponseModel? generalResponseModel = await Get.find<CommonApiController>()
          .getCommentsListingRequest(
              postId,
              updatePage
                  ? (commentsHistoryListing.last.commentsPagination?.currentPage ?? 0) + 1
                  : null);
      if (generalResponseModel?.status?.success == true && generalResponseModel?.data != null) {
        if (updatePage) {
          commentsHistoryListing.last.commentsListing ??= [];
          commentsHistoryListing.last.commentsListing!.addAll(List<GlobalCommentModel>.from(
                  generalResponseModel?.data.map((dynamic e) => GlobalCommentModel.fromJson(e)))
              .toList());
        } else {
          commentsHistoryListing.last.commentsListing = List<GlobalCommentModel>.from(
                  generalResponseModel?.data.map((dynamic e) => GlobalCommentModel.fromJson(e)))
              .toList();
        }
        commentsHistoryListing.last.commentsPagination =
            generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
      }
    } catch (e) {
      log("Exception in parsing comments data=> ${e.toString()}");
    }
    commentsHistoryListing.last.commentsListing ??= [];
    isLoadingMoreData = false;
    update();
  }

  ///like button On tap
  ///
  likeAComment(int commentId, int? parentId) async {
    GeneralResponseModel? generalResponse = await Get.find<CommonApiController>().likeRequest(
        PageTypeEnums.Comment.name, commentId, Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      if (parentId != null && parentId != 0) {
        int? index = commentsHistoryListing.last.commentsListing
            ?.indexWhere((element) => element.id == parentId);
        if (index != null && index != -1) {
          int? replyIndex = commentsHistoryListing.last.commentsListing![index].replies
              ?.indexWhere((element) => element.id == commentId);
          if (replyIndex != null && replyIndex != -1) {
            commentsHistoryListing.last.commentsListing?[index].replies![replyIndex].likesCount =
                (commentsHistoryListing
                            .last.commentsListing?[index].replies![replyIndex].likesCount ??
                        0) +
                    1;
            commentsHistoryListing.last.commentsListing?[index].replies![replyIndex].isLiked = 1;
          }
        }
      } else {
        int? index = commentsHistoryListing.last.commentsListing
            ?.indexWhere((element) => element.id == commentId);
        if (index != null && index != -1) {
          commentsHistoryListing.last.commentsListing?[index].likesCount =
              (commentsHistoryListing.last.commentsListing?[index].likesCount ?? 0) + 1;
          commentsHistoryListing.last.commentsListing?[index].isLiked = 1;
        }
      }
      update();
    }
  }

  ///un like button On tap
  ///
  unlikeAComment(int commentId, int? parentId) async {
    GeneralResponseModel? generalResponse = await Get.find<CommonApiController>().unlikeRequest(
        PageTypeEnums.Comment.name, commentId, Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      if (parentId != null && parentId != 0) {
        int? index = commentsHistoryListing.last.commentsListing
            ?.indexWhere((element) => element.id == parentId);
        if (index != null && index != -1) {
          int? replyIndex = commentsHistoryListing.last.commentsListing![index].replies
              ?.indexWhere((element) => element.id == commentId);
          if (replyIndex != null && replyIndex != -1) {
            commentsHistoryListing.last.commentsListing?[index].replies![replyIndex].likesCount =
                (commentsHistoryListing
                            .last.commentsListing?[index].replies![replyIndex].likesCount ??
                        0) -
                    1;
            commentsHistoryListing.last.commentsListing?[index].replies![replyIndex].isLiked = 0;
          }
        }
      } else {
        int? index = commentsHistoryListing.last.commentsListing
            ?.indexWhere((element) => element.id == commentId);
        if (index != null && index != -1) {
          commentsHistoryListing.last.commentsListing?[index].likesCount =
              (commentsHistoryListing.last.commentsListing?[index].likesCount ?? 0) - 1;
          commentsHistoryListing.last.commentsListing?[index].isLiked = 0;
        }
      }
      update();
    }
  }

  ///add reply to a comment
  ///
  addAReplyToAComment(int profileId, CommentModel commentModel) async {
    isLoading = true;
    update();
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().addCommentRequest(commentModel);
    if (generalResponse?.status?.success == true) {
      addNewReplyToListing(profileId, commentModel.postId!, generalResponse!);
      commentEffectOnTimelines(commentModel.postId!);
      isLoading = false;
      resetLocalCommentModel();
      update();
    } else if (generalResponse?.status?.success == false) {
      Util.showToast(generalResponse?.status?.message ?? AppTexts.errorTryAGainLater);
    }
  }

  ///update a comment
  ///
  updateCommentRequest(CommentModel commentModel) async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().updateCommentRequest(commentModel);
    if (generalResponse?.status?.success == true) {
      if (commentModel.parentId == null || commentModel.parentId == 0) {
        int? index = commentsHistoryListing.last.commentsListing
            ?.indexWhere((element) => element.id.toString() == commentModel.id);
        if (index != null && index != -1) {
          commentsHistoryListing.last.commentsListing ??= [];
          GlobalCommentModel? comment = GlobalCommentModel.fromJson(generalResponse!.data);
          List<Map<String, dynamic>> replies = commentsHistoryListing
                  .last.commentsListing![index].replies
                  ?.map((e) => e.toJson())
                  .toList() ??
              [];
          comment.replies =
              List<GlobalCommentModel>.from(replies.map((e) => GlobalCommentModel.fromJson(e)))
                  .toList();
          commentsHistoryListing.last.commentsListing!.removeAt(index);
          commentsHistoryListing.last.commentsListing!.insert(index, comment);
        }
      } else {
        int? index = commentsHistoryListing.last.commentsListing
            ?.indexWhere((element) => element.id == commentModel.parentId);
        if (index != null && index != -1) {
          commentsHistoryListing.last.commentsListing?[index].replies ??= [];
          commentsHistoryListing.last.commentsListing?[index].replies!
              .removeWhere((element) => element.id.toString() == commentModel.id);
          commentsHistoryListing.last.commentsListing?[index].replies!
              .insert(0, GlobalCommentModel.fromJson(generalResponse!.data));
        }
      }
      resetLocalCommentModel();
      update();
    }
  }

  ///delete comment request
  ///
  deleteComment(int id, {int? parentId}) async {
    GeneralResponseModel? generalResponse =
        await Get.find<CommonApiController>().deleteCommentRequest(id);
    if (generalResponse?.status?.success == true) {
      if (parentId != null && parentId != 0) {
        int? index = commentsHistoryListing.last.commentsListing
            ?.indexWhere((element) => element.id == parentId);
        if (index != null && index != -1) {
          commentsHistoryListing.last.commentsListing?[index].replies ??= [];
          commentsHistoryListing.last.commentsListing?[index].replies!
              .removeWhere((element) => element.id == id);
        }
      } else {
        int? index =
            commentsHistoryListing.last.commentsListing?.indexWhere((element) => element.id == id);
        if (index != null && index != -1) {
          int? postId = commentsHistoryListing.last.commentsListing?[index].postId;
          commentsHistoryListing.last.commentsListing?.removeAt(index);
          deleteCommentEffectForNewsFeedANDTimelines(postId!);
        }
      }
      update();
    }
  }

  ///Hide/Show comment request
  ///
  hideShowCommentRequest(int commentId, int status, {int? parentId}) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().hideShowCommentRepo(commentId, status);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        if (parentId == null) {
          commentsHistoryListing.last.commentsListing?.every((element) {
            if (element.id == commentId) {
              element.status = status;
            }
            return true;
          });
        } else {
          commentsHistoryListing.last.commentsListing?.every((element) {
            if (element.id == parentId) {
              element.replies?.every((commentReply) {
                if (commentReply.id == commentId) {
                  commentReply.status = status;
                }
                return true;
              });
            }
            return true;
          });
        }
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in hide/show a comment request => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///reset local comment model
  ///
  resetLocalCommentModel() {
    commentsHistoryListing.last.commentLocaleModel.value.id = null;
    commentsHistoryListing.last.commentLocaleModel.value.parentId = null;
    commentsHistoryListing.last.commentLocaleModel.value.text = null;
    commentsHistoryListing.last.commentLocaleModel.value.commentImage = null;
    commentsHistoryListing.last.commentLocaleModel.value.isLongPress = null;
    commentsHistoryListing.last.commentLocaleModel.value.isReply = null;
    commentsHistoryListing.last.commentLocaleModel.value.replyingTo = null;
    commentsHistoryListing.last.commentTextController.clear();
    update();
  }

  ///add comment effect on timelines
  ///
  commentEffectOnTimelines(int postId) {
    commentEffectOnNewsFeedTimeline(postId);
    commentEffectOnPoliticianTimeline(postId);
    commentEffectOnPartyOrgaTimeline(postId);
    commentEffectOnUsersTimeline(postId);
    commentEffectOnBusinessTimeline(postId);
    commentEffectOnEventTimeline(postId);
    commentEffectOnIssueTimeline(postId);
    commentEffectOnPostDetails(postId);
  }

  deleteCommentEffectForNewsFeedANDTimelines(int postId) {
    commentEffectOnUsersTimeline(postId, isDeleted: true);
    commentEffectOnPartyOrgaTimeline(postId, isDeleted: true);
    commentEffectOnPoliticianTimeline(postId, isDeleted: true);
    commentEffectOnNewsFeedTimeline(postId, isDeleted: true);
    commentEffectOnBusinessTimeline(postId, isDeleted: true);
    deleteCommentEffectOnEventTimeline(postId, isDeleted: true);
    deleteCommentEffectOnIssueTimeline(postId, isDeleted: true);
    commentEffectOnPostDetails(postId, isDeleted: true);
  }

  ///add comment effect on politician timeline's post
  ///
  commentEffectOnNewsFeedTimeline(postId, {bool? isDeleted = false}) {
    HomeController homeController = Get.find<HomeController>();
    int? index = homeController.newsFeedListing?.indexWhere((element) => element.id == postId);
    if (index != null && index != -1) {
      if (isDeleted == true && (homeController.newsFeedListing?[index].commentsCount ?? 0) > 0) {
        homeController.newsFeedListing?[index].commentsCount =
            (homeController.newsFeedListing?[index].commentsCount ?? 0) - 1;
      } else {
        homeController.newsFeedListing?[index].commentsCount =
            (homeController.newsFeedListing?[index].commentsCount ?? 0) + 1;
      }
    }
    homeController.update();
  }

  ///delete comment effect on event's timeline's post
  ///
  deleteCommentEffectOnEventTimeline(postId, {bool? isDeleted = false}) {
    if (Get.isRegistered<EventController>() &&
        Get.find<EventController>().eventsDetails.isNotEmpty) {
      EventController eventController = Get.find<EventController>();
      int? index = eventController.eventsDetails.last.eventTimeline
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        if (isDeleted == true &&
            (eventController.eventsDetails.last.eventTimeline?[index].commentsCount ?? 0) > 0) {
          eventController.eventsDetails.last.eventTimeline?[index].commentsCount =
              (eventController.eventsDetails.last.eventTimeline?[index].commentsCount ?? 0) - 1;
        } else {
          eventController.eventsDetails.last.eventTimeline?[index].commentsCount =
              (eventController.eventsDetails.last.eventTimeline?[index].commentsCount ?? 0) + 1;
        }
      }
      eventController.update();
    }
  }

  ///delete comment effect on issue's timeline's post
  ///
  deleteCommentEffectOnIssueTimeline(postId, {bool? isDeleted = false}) {
    if (Get.isRegistered<IssuesController>() &&
        Get.find<IssuesController>().issueDetailsList.isNotEmpty) {
      IssuesController issueController = Get.find<IssuesController>();
      int? index = issueController.issueDetailsList.last.issueTimeline
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        if (isDeleted == true &&
            (issueController.issueDetailsList.last.issueTimeline?[index].commentsCount ?? 0) > 0) {
          issueController.issueDetailsList.last.issueTimeline?[index].commentsCount =
              (issueController.issueDetailsList.last.issueTimeline?[index].commentsCount ?? 0) - 1;
        } else {
          issueController.issueDetailsList.last.issueTimeline?[index].commentsCount =
              (issueController.issueDetailsList.last.issueTimeline?[index].commentsCount ?? 0) + 1;
        }
      }
      issueController.update();
    }
  }

  ///add comment effect on politician timeline's post
  ///
  commentEffectOnPoliticianTimeline(postId, {bool? isDeleted = false}) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      int? index = politicianController.politicianDetailList.last.timelineListing
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        if (isDeleted == true &&
            (politicianController.politicianDetailList.last.timelineListing?[index].commentsCount ??
                    0) >
                0) {
          politicianController.politicianDetailList.last.timelineListing?[index].commentsCount =
              (politicianController
                          .politicianDetailList.last.timelineListing?[index].commentsCount ??
                      0) -
                  1;
        } else {
          politicianController.politicianDetailList.last.timelineListing?[index].commentsCount =
              (politicianController
                          .politicianDetailList.last.timelineListing?[index].commentsCount ??
                      0) +
                  1;
        }
      }
      politicianController.update();
    }
  }

  ///add comment effect on politician timeline's post
  ///
  commentEffectOnPartyOrgaTimeline(postId, {bool? isDeleted = false}) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      int? index = partyController.timelineListing?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        if (isDeleted == true && (partyController.timelineListing?[index].commentsCount ?? 0) > 0) {
          partyController.timelineListing?[index].commentsCount =
              (partyController.timelineListing?[index].commentsCount ?? 0) - 1;
        } else {
          partyController.timelineListing?[index].commentsCount =
              (partyController.timelineListing?[index].commentsCount ?? 0) + 1;
        }
      }
      partyController.update();
    }
  }

  ///add comment effect on user's timeline's post
  ///
  commentEffectOnUsersTimeline(postId, {bool? isDeleted = false}) {
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      ProfileViewController profileViewController = Get.find<ProfileViewController>();
      int? index = profileViewController.userProfileDetailsList.last.timelineListing
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        if (isDeleted == true &&
            (profileViewController
                        .userProfileDetailsList.last.timelineListing?[index].commentsCount ??
                    0) >
                0) {
          profileViewController.userProfileDetailsList.last.timelineListing?[index].commentsCount =
              (profileViewController
                          .userProfileDetailsList.last.timelineListing?[index].commentsCount ??
                      0) -
                  1;
        } else {
          profileViewController.userProfileDetailsList.last.timelineListing?[index].commentsCount =
              (profileViewController
                          .userProfileDetailsList.last.timelineListing?[index].commentsCount ??
                      0) +
                  1;
        }
      }
      profileViewController.update();
    }
  }

  ///add comment effect on business's timeline's post
  ///
  commentEffectOnBusinessTimeline(postId, {bool? isDeleted = false}) {
    if (Get.isRegistered<VendorController>()) {
      VendorController businessController = Get.find<VendorController>();
      int? index = businessController.timelinePosts?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        if (isDeleted == true &&
            (businessController.timelinePosts?[index].commentsCount ?? 0) > 0) {
          businessController.timelinePosts![index].commentsCount =
              (businessController.timelinePosts?[index].commentsCount ?? 0) - 1;
        } else {
          businessController.timelinePosts?[index].commentsCount =
              (businessController.timelinePosts?[index].commentsCount ?? 0) + 1;
        }
      }
      businessController.update();
    }
  }

  ///add comment effect on issue's timeline's post
  ///
  commentEffectOnIssueTimeline(postId, {bool? isDeleted = false}) {
    if (Get.isRegistered<IssuesController>() &&
        Get.find<IssuesController>().issueDetailsList.isNotEmpty) {
      IssuesController issuesController = Get.find<IssuesController>();
      int? index = issuesController.issueDetailsList.last.issueTimeline
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        if (isDeleted == true &&
            ((issuesController.issueDetailsList.last.issueTimeline![index].commentsCount ?? 0) >
                0)) {
          issuesController.issueDetailsList.last.issueTimeline![index].commentsCount =
              (issuesController.issueDetailsList.last.issueTimeline![index].commentsCount ?? 0) - 1;
        } else {
          issuesController.issueDetailsList.last.issueTimeline![index].commentsCount =
              (issuesController.issueDetailsList.last.issueTimeline![index].commentsCount ?? 0) + 1;
        }
      }
      issuesController.update();
    }
  }

  ///add comment effect on event's timeline's post
  ///
  commentEffectOnEventTimeline(postId, {bool? isDeleted = false}) {
    log("in event timeline comment effect");
    if (Get.isRegistered<EventController>() &&
        Get.find<EventController>().eventsDetails.isNotEmpty) {
      EventController eventController = Get.find<EventController>();
      eventController.eventsDetails.every((eventDetail) {
        int? index = eventDetail.eventTimeline?.indexWhere((element) => element.id == postId);
        if (index != null && index != -1) {
          if (isDeleted == true && (eventDetail.eventTimeline?[index].commentsCount ?? 0) > 0) {
            eventDetail.eventTimeline![index].commentsCount =
                (eventDetail.eventTimeline?[index].commentsCount ?? 0) - 1;
          } else {
            eventDetail.eventTimeline?[index].commentsCount =
                (eventDetail.eventTimeline?[index].commentsCount ?? 0) + 1;
          }
        }
        return true;
      });
      eventController.update();
    }
  }

  ///add comment effect on post's details list
  ///
  commentEffectOnPostDetails(postId, {bool? isDeleted = false}) {
    log("in update comments count on details");
    if (Get.isRegistered<MediaPreviewController>() &&
        Get.find<MediaPreviewController>().postDetailsListing.isNotEmpty) {
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      int? index =
          mediaPreviewController.postDetailsListing.indexWhere((element) => element.id == postId);
      if (index != -1) {
        log("in second if");
        if (isDeleted == true &&
            (mediaPreviewController.postDetailsListing[index].commentsCount ?? 0) > 0) {
          mediaPreviewController.postDetailsListing[index].commentsCount =
              (mediaPreviewController.postDetailsListing[index].commentsCount ?? 0) - 1;
        } else {
          mediaPreviewController.postDetailsListing[index].commentsCount =
              (mediaPreviewController.postDetailsListing[index].commentsCount ?? 0) + 1;
        }
      }
      mediaPreviewController.update();
    }
    if (Get.find<MediaPreviewController>().globalTimelineModel != null) {
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      if (mediaPreviewController.globalTimelineModel?.id == postId) {
        log("in second if");
        if (isDeleted == true &&
            (mediaPreviewController.globalTimelineModel?.commentsCount ?? 0) > 0) {
          mediaPreviewController.globalTimelineModel?.commentsCount =
              (mediaPreviewController.globalTimelineModel?.commentsCount ?? 0) - 1;
        } else {
          mediaPreviewController.globalTimelineModel?.commentsCount =
              (mediaPreviewController.globalTimelineModel?.commentsCount ?? 0) + 1;
        }
      }
      mediaPreviewController.update();
    }
  }
}
