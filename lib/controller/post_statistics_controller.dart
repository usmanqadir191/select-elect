import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/history_models/post_statistics_history_model.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/utils/util.dart';

class PostStatisticsController extends GetxController {
  List<PostStatisticsHistoryModel> postStatisticsData = [];

  ///on in it
  @override
  onInit() {
    super.onInit();
  }

  ///function to initialize the new data
  dataInitializer(GlobalTimelineModel? postModel, GlobalCommentModel? commentModel) {
    PostStatisticsHistoryModel postStatisticsHistoryModel = PostStatisticsHistoryModel(
        commentModel: commentModel,
        postModel: postModel,
        likesCount: postModel != null ? postModel.likesCount : commentModel?.likesCount,
        sharesCount: postModel?.sharesCount ?? 0,
        currentId: postModel != null ? postModel.id! : commentModel!.id!,
        sharesPagination: GlobalPaginationModel(),
        likersPagination: GlobalPaginationModel(),
        likersScrollController: ScrollController(),
        sharesScrollController: ScrollController());
    postStatisticsData.add(postStatisticsHistoryModel);
    addListenerToLikesListing();
    addListenerToSharesListing();
    getLikesListing(postStatisticsHistoryModel.commentModel, postStatisticsHistoryModel.postModel);
    getSharesListing(postStatisticsHistoryModel.postModel);

    update();
  }

  ///post likes count on tap
  ///
  postLikesCountOnTap(GlobalTimelineModel globalTimelineModel) {
    Get.put(PostStatisticsController());
    Get.find<HomeController>().postInfoTabController.animateTo(0);
    Get.find<PostStatisticsController>().dataInitializer(globalTimelineModel, null);
    Get.toNamed(routePostInfo)?.then((value) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (Get.isRegistered<PostStatisticsController>()) {
          Get.find<PostStatisticsController>().postStatisticsData.removeLast();
          Get.find<PostStatisticsController>().update();
          if (Get.find<PostStatisticsController>().postStatisticsData.isEmpty) {
            Get.delete<PostStatisticsController>();
          }
        }
      });
    });
  }

  ///post shares count on tap
  ///
  postSharesCountOnTap(GlobalTimelineModel globalTimelineModel) {
    Get.put(PostStatisticsController());
    Get.find<HomeController>().postInfoTabController.animateTo(1);
    Get.find<PostStatisticsController>().dataInitializer(globalTimelineModel, null);
    Get.toNamed(routePostInfo)?.then((value) {
      Future.delayed(const Duration(seconds: 1), () {
        if (Get.isRegistered<PostStatisticsController>()) {
          Get.find<PostStatisticsController>().postStatisticsData.removeLast();
          Get.find<PostStatisticsController>().update();
          if (Get.find<PostStatisticsController>().postStatisticsData.isEmpty) {
            Get.delete<PostStatisticsController>();
          }
        }
      });
    });
  }

  ///comment likes count on tap
  ///
  commentLikesCountOnTap(GlobalCommentModel commentModel) {
    Get.put(PostStatisticsController());
    Get.find<PostStatisticsController>().dataInitializer(null, commentModel);
    Get.toNamed(routePostInfo)?.then((value) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (Get.isRegistered<PostStatisticsController>()) {
          Get.find<PostStatisticsController>().postStatisticsData.removeLast();
          Get.find<PostStatisticsController>().update();
          if (Get.find<PostStatisticsController>().postStatisticsData.isEmpty) {
            Get.delete<PostStatisticsController>();
          }
        }
      });
    });
  }

  getLikesListing(GlobalCommentModel? commentModel, GlobalTimelineModel? postModel) {
    if (commentModel != null) {
      postStatisticsData.last.likesCount = commentModel.likesCount ?? 0;
      getPostOrCommentLikesListing(commentModel.id!,
          type: PageTypeEnums.Comment.name, updatePage: false);
    } else if (postModel != null) {
      postStatisticsData.last.likesCount = postModel.likesCount ?? 0;
      postStatisticsData.last.sharesCount = postModel.sharesCount ?? 0;
      getPostOrCommentLikesListing(postModel.id!, type: PageTypeEnums.Post.name, updatePage: false);
    }
    update();
  }

  getSharesListing(GlobalTimelineModel? postModel) {
    if (postModel != null) {
      getSharesListingOfAPostRequest(postModel.id!,
          type: PageTypeEnums.Post.name, updatePage: false);
    }
    update();
  }

  ///adding listener to states listing
  ///
  ///function to add listener to likes listing
  ///
  addListenerToLikesListing() {
    postStatisticsData.last.likersScrollController.addListener(() {
      if (postStatisticsData.last.likersScrollController.position.maxScrollExtent ==
          postStatisticsData.last.likersScrollController.position.pixels) {
        if ((postStatisticsData.last.likersPagination.currentPage ?? 0) <
            (postStatisticsData.last.likersPagination.lastPage ?? 0)) {
          getPostOrCommentLikesListing(postStatisticsData.last.currentId!,
              type: postStatisticsData.last.commentModel == null
                  ? PageTypeEnums.Post.name
                  : PageTypeEnums.Comment.name,
              updatePage: true);
        }
      }
    });
  }

  ///function to add listener to shares listing
  ///
  addListenerToSharesListing() {
    postStatisticsData.last.sharesScrollController.addListener(() {
      if (postStatisticsData.last.sharesScrollController.position.maxScrollExtent ==
          postStatisticsData.last.sharesScrollController.position.pixels) {
        if ((postStatisticsData.last.sharesPagination.currentPage ?? 0) <
            (postStatisticsData.last.sharesPagination.lastPage ?? 0)) {
          getSharesListingOfAPostRequest(postStatisticsData.last.postModel!.id!,
              type: PageTypeEnums.Post.name, updatePage: true);
        }
      }
    });
  }

  ///updating followers data
  ///
  addDataToLikers(GeneralResponseModel? generalResponseModel, {bool? updatePage = false}) {
    if (updatePage!) {
      postStatisticsData.last.likers ??= [];
      postStatisticsData.last.likers!.addAll(
          List<UserGlobal>.from(generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
              .toList());
    } else {
      postStatisticsData.last.likers =
          List<UserGlobal>.from(generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
              .toList();
    }
    postStatisticsData.last.likersPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating post sharers data
  ///
  addDataToShares(GeneralResponseModel? generalResponseModel, {bool? updatePage = false}) {
    if (updatePage!) {
      postStatisticsData.last.shares ??= [];
      postStatisticsData.last.shares!.addAll(
          List<UserGlobal>.from(generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
              .toList());
    } else {
      postStatisticsData.last.shares =
          List<UserGlobal>.from(generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
              .toList();
    }
    postStatisticsData.last.sharesPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///get likes listing of a post or comment
  ///
  getPostOrCommentLikesListing(int id, {String? type = "Post", bool? updatePage = false}) async {
    int currentPage = 1;
    if (updatePage!) {
      currentPage = (postStatisticsData.last.likersPagination.currentPage ?? 0) + 1;
    }
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getPostCommentsLikesListing(ApiHelper()
              .getPostCommentsLikesQueryParams(id, type: type, page: currentPage, perPage: 15));
      if (generalResponseModel?.status?.success == true) {
        addDataToLikers(generalResponseModel, updatePage: updatePage);
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in getting post or comment likes listing request=> ${e.toString()}");
    }
    postStatisticsData.last.likers ??= [];
    update();
  }

  ///get shares listing of post
  ///
  getSharesListingOfAPostRequest(int id, {String? type = "Post", bool? updatePage = false}) async {
    int currentPage = 1;
    postStatisticsData.last.shares ??= null;
    if (updatePage!) {
      currentPage = (postStatisticsData.last.sharesPagination.currentPage ?? 0) + 1;
    }
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getStatesListingRepoFunction(ApiHelper().getCustomStatesListingParams(
              type: type, id: id, page: currentPage, perPage: 15, isShare: true));
      update();
      if (generalResponseModel?.status?.success == true) {
        addDataToShares(generalResponseModel, updatePage: updatePage);
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in getting post or comment shares listing request=> ${e.toString()}");
    }
    update();
  }
}
