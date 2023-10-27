import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/states_models/follower.dart';
import 'package:select_elect/model/global/timeline_models/global_comment_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/utils/util.dart';

class PostStatisticsController extends GetxController {
  PostStatisticsController({this.commentModel, this.postModel});

  RxInt likesCount = 0.obs;
  RxInt sharesCount = 0.obs;

  List<Follower>? followers;
  GlobalCommentModel? commentModel;
  GlobalTimelineModel? postModel;
  List<UserGlobal>? likers;
  List<UserGlobal>? shares;
  int? currentId;

  ///pagination models
  ///
  GlobalPaginationModel likersPagination = GlobalPaginationModel();
  GlobalPaginationModel sharesPagination = GlobalPaginationModel();

  ///scroll controllers
  ///
  ScrollController likersScrollController = ScrollController();
  ScrollController sharesScrollController = ScrollController();

  ///on in it
  @override
  onInit() {
    getLikesListing(commentModel, postModel);
    getSharesListing(postModel);
    addListenerToLikesListing();
    addListenerToSharesListing();
    super.onInit();
  }

  getLikesListing(
      GlobalCommentModel? commentModel, GlobalTimelineModel? postModel) {
    if (commentModel != null) {
      likesCount.value = commentModel.likesCount ?? 0;
      getPostOrCommentLikesListing(commentModel.id!,
          type: PageTypeEnums.Comment.name, updatePage: false);
    } else if (postModel != null) {
      likesCount.value = postModel.likesCount ?? 0;
      sharesCount.value = postModel.sharesCount ?? 0;
      getPostOrCommentLikesListing(postModel.id!,
          type: PageTypeEnums.Post.name, updatePage: false);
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
    likersScrollController.addListener(() {
      if (likersScrollController.position.maxScrollExtent ==
          likersScrollController.position.pixels) {
        if ((likersPagination.currentPage ?? 0) <
            (likersPagination.lastPage ?? 0)) {
          getPostOrCommentLikesListing(currentId!,
              type: commentModel == null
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
    sharesScrollController.addListener(() {
      if (sharesScrollController.position.maxScrollExtent ==
          sharesScrollController.position.pixels) {
        if ((sharesPagination.currentPage ?? 0) <
            (sharesPagination.lastPage ?? 0)) {
          getSharesListingOfAPostRequest(postModel!.id!,
              type: PageTypeEnums.Post.name, updatePage: true);
        }
      }
    });
  }

  ///followUnFollowEffectsForFollowers
  ///
  followUnFollowEffectForFollowers(int followableId, {bool? isFollow = false}) {
    if (isFollow!) {
      int? index = followers
          ?.indexWhere((element) => element.followerableId == followableId);
      if (index != null && index != -1) {
        followers?[index].followerable?.isFollowed = true;
        update();
      }
    } else {
      log("in else");
      int? index = followers
          ?.indexWhere((element) => element.followerableId == followableId);
      if (index != null && index != -1) {
        followers?[index].followerable?.isFollowed = false;
        update();
      }
    }
  }

  ///updating followers data
  ///
  addDataToLikers(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    print(generalResponseModel?.data);
    if (updatePage!) {
      likers ??= [];
      likers!.addAll(List<UserGlobal>.from(
              generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
          .toList());
    } else {
      likers = List<UserGlobal>.from(
              generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
          .toList();
    }
    likersPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    print(likers?.length);
    update();
  }

  ///updating followers data
  ///
  addDataToShares(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      shares ??= [];
      shares!.addAll(List<UserGlobal>.from(
              generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
          .toList());
    } else {
      shares = List<UserGlobal>.from(
              generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
          .toList();
    }
    sharesPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///get likes listing of a post or comment
  ///
  getPostOrCommentLikesListing(int id,
      {String? type = "Post", bool? updatePage = false}) async {
    int currentPage = 1;
    if (updatePage!) {
      currentPage = (likersPagination.currentPage ?? 0) + 1;
    }
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getPostCommentsLikesListing(ApiHelper()
              .getPostCommentsLikesQueryParams(id,
                  type: type, page: currentPage, perPage: 15));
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
    likers ??= [];
    update();
  }

  ///get shares listing of post
  ///
  getSharesListingOfAPostRequest(int id,
      {String? type = "Post", bool? updatePage = false}) async {
    int currentPage = 1;
    shares ??= null;
    if (updatePage!) {
      currentPage = (likersPagination.currentPage ?? 0) + 1;
    }
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getStatesListingRepoFunction(ApiHelper()
              .getCustomStatesListingParams(
                  type: type, id: id, page: currentPage, perPage: 15));
      update();
      if (generalResponseModel?.status?.success == true) {
        // addDataToLikers(generalResponseModel, updatePage: updatePage);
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

  ///follow effect
  ///
  followEffectOnStatesListing(int followerableId, int followableId) {
    int? index = followers
        ?.indexWhere((element) => element.followerableId == followerableId);
    if (index != null) {
      followers?[index].followerable?.isFollowed = true;
    }
    if (Get.isRegistered<ProfileViewController>()) {
      Get.find<ProfileViewController>().userGlobal.value.followingsCount =
          Get.find<ProfileViewController>().userGlobal.value.followingsCount! +
              1;
    }
    if (Get.isRegistered<PoliticianController>()) {
      Get.find<PoliticianController>().getFollowingPoliticiansListing(
          Get.find<UserController>().userModel.value.id!,
          type: PageTypeEnums.User.name);
    }
    if (Get.isRegistered<PartyController>()) {
      Get.find<PartyController>().getFollowingPartiesListing(
          Get.find<UserController>().userModel.value.id!,
          type: PageTypeEnums.User.name);
    }
    if (Get.isRegistered<VendorController>()) {
      ///TODO of followings vendors listing
    }
    if (Get.isRegistered<DiscoverSearchController>()) {
      DiscoverSearchController discoverSearchController =
          Get.find<DiscoverSearchController>();

      discoverSearchController
          .followUnFollowEffectForOrganization(followableId);
      discoverSearchController
          .followUnFollowEffectForPoliticalParty(followableId);
      discoverSearchController.followUnFollowEffectForUsers(followableId);
      discoverSearchController.followUnFollowEffectForVendor(followableId);
      discoverSearchController.followUnFollowEffectForPolitician(followableId);
    }
    update();
  }

// ////FOLLOW ON TAP FUNCTION
// ///
// /// follow on tap
// ///
// unFollowOnTap(String followableType, int followableId,
//     String followerableType, int followerableId,
//     {bool? fromFollowers = true}) async {
//   Util.showLoading(AppTexts.processing);
//   GeneralResponseModel? generalResponseModel =
//       await Get.find<CommonApiController>()
//           .unfollowRequest(followableType, followableId, followerableId);
//   log("before try");
//   try {
//     if (generalResponseModel?.status?.success == true) {
//       if (fromFollowers!) {
//         int? index = followers!
//             .indexWhere((element) => element.followerableId == followableId);
//         if (index != -1) {
//           followers?[index].followerable?.isFollowed = false;
//         }
//       } else {
//         followings
//             ?.removeWhere((element) => element.followableId == followableId);
//         if ((followings?.length ?? 0) < 15) {
//           getStatesListing(Get.find<UserController>().userModel.value.id!,
//               action: StatesEnums.Followings.name,
//               type: PageTypeEnums.User.name);
//         }
//       }
//       Get.find<DiscoverSearchController>()
//           .followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
//       update();
//     } else if (generalResponseModel?.status?.message != null) {
//       Util.dismiss();
//       Util.showErrorSnackBar(generalResponseModel!.status!.message!);
//     }
//   } catch (e) {
//     Util.dismiss();
//     Util.showErrorSnackBar(AppTexts.errorTryAGainLater);
//
//     log("exception in unfollow decrement ${e.toString()}");
//   }
// }

//   ///// /// follow on tap
// //   ///
//   followOnTap(String followableType, int followableId, String followerableType,
//       int followerableId,
//       {bool? fromFollowers = true}) async {
//     Util.showLoading(AppTexts.processing);
//     GeneralResponseModel? generalResponseModel =
//         await Get.find<CommonApiController>()
//             .followRequest(followableType, followableId, followerableId);
//     try {
//       if (generalResponseModel?.status?.success == true) {
//         Util.dismiss();
//         if (fromFollowers!) {
//           int index = followers!
//               .indexWhere((element) => element.followerableId == followableId);
//           if (index != -1) {
//             followers?[index].followerable?.isFollowed = true;
//           }
//         }
//         Get.find<DiscoverSearchController>()
//             .followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
//         getStatesListing(followerableId,
//             action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
//         update();
//       } else if (generalResponseModel?.status?.message != null) {
//         Util.dismiss();
//         Util.showErrorSnackBar(generalResponseModel!.status!.message!);
//       }
//     } catch (e) {
//       Util.dismiss();
//       Util.showErrorSnackBar(AppTexts.errorTryAGainLater);
//       log("exception in follow => ${e.toString()}");
//     }
//   }
}
