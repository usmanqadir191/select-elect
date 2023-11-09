import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/history_models/user_profile_data.dart';
import 'package:select_elect/repositories/user_repository.dart';
import 'package:select_elect/utils/util.dart';

class ProfileViewController extends GetxController
    with GetSingleTickerProviderStateMixin {
  late TabController timelineInfoTabController;
  List<UserProfileDetailModel> userProfileDetailsList = [];

  @override
  Future<void> onInit() async {
    timelineInfoTabController = TabController(length: 4, vsync: this);
    super.onInit();
  }

  ///adding data to profileDetailsList
  ///
  addDataToUserProfileDetailsList(UserGlobal userGlobal, isPublicView) {
    userProfileDetailsList.add(UserProfileDetailModel(
        isPublicView: isPublicView,
        isProfileLocked: false,
        profileScrollController: ScrollController(),
        mediaScrollController: ScrollController(),
        timelineScrollController: ScrollController(),
        isSeeMoreAbout: false,
        isProfileScroll: false,
        timelinePagination: GlobalPaginationModel(),
        mediaPagination: GlobalPaginationModel(),
        index: userProfileDetailsList.length,
        userGlobal: userGlobal));
    log("list length: ${userProfileDetailsList.length}");
    addListenerToTimelineScrollController(userProfileDetailsList.length - 1);
    addListenerToMediaScrollController(userProfileDetailsList.length - 1);
    listenToUserProfileScrollingState(userProfileDetailsList.length - 1);
    getTimelineListingRequest(
        userProfileDetailsList.length - 1,
        userProfileDetailsList[userProfileDetailsList.length - 1]
            .userGlobal!
            .id!);
    getUserMediaRequest(
        userProfileDetailsList.length - 1,
        userProfileDetailsList[userProfileDetailsList.length - 1]
            .userGlobal!
            .id!);
    update();
  }

  ///function to go to user details screen
  ///
  goToUserDetailsScreen(UserGlobal userGlobal,
      {bool removeController = false, isPublicView = true}) {
    addDataToUserProfileDetailsList(userGlobal, isPublicView);
    Get.toNamed(routesUserProfile,
            arguments: userProfileDetailsList.length - 1)!
        .then((value) {
      Future.delayed(const Duration(milliseconds: 500), () {
        if (Get.isRegistered<ProfileViewController>()) {
          userProfileDetailsList.last.profileScrollController.dispose();
          userProfileDetailsList.last.timelineScrollController.dispose();
          userProfileDetailsList.last.mediaScrollController.dispose();
          userProfileDetailsList.removeLast();
          update();
          if (userProfileDetailsList.isEmpty) {
            Get.delete<ProfileViewController>();
          }
        }
      });
    });
  }

  ///function to add listener to listen the
  ///profile scrolling state
  listenToUserProfileScrollingState(int index) {
    userProfileDetailsList[index].profileScrollController.addListener(() {
      if (userProfileDetailsList[index]
              .profileScrollController
              .position
              .userScrollDirection ==
          ScrollDirection.forward) {
        userProfileDetailsList[index].isProfileScroll = false;
        update();
      }
      if (userProfileDetailsList[index]
              .profileScrollController
              .position
              .userScrollDirection ==
          ScrollDirection.reverse) {
        userProfileDetailsList[index].isProfileScroll = true;
        update();
      }
    });
  }

  ///function to change the user about state
  ///expand to collapse or collapse to expand
  updateUserAboutSeeMore(int index) {
    userProfileDetailsList[index].isSeeMoreAbout =
        !(userProfileDetailsList[index].isSeeMoreAbout);
    update();
  }

  ///function to update timeline info selected tab index
  updateTimelineInfoTab(int index) {
    timelineInfoTabController.index = index;
    update();
  }

  ///change profile view type
  toggleProfileViewType(bool value, index) {
    userProfileDetailsList[index].isPublicView = value;
    update();
  }

  ///set user model value
  ///
  setUserModel(int index) {
    userProfileDetailsList[index].userGlobal =
        Get.find<UserController>().userModel.value;
    update();
  }

  ///add listener to user timeline scroll controller
  ///
  addListenerToTimelineScrollController(int index) {
    userProfileDetailsList[index].timelineScrollController.addListener(() {
      if (userProfileDetailsList[index].timelineScrollController.hasClients) {
        if (userProfileDetailsList[index]
                .timelineScrollController
                .position
                .pixels ==
            userProfileDetailsList[index]
                .timelineScrollController
                .position
                .maxScrollExtent) {
          if ((userProfileDetailsList[index].timelinePagination?.currentPage ??
                  0) <
              (userProfileDetailsList[index].timelinePagination?.lastPage ??
                  0)) {
            getTimelineListingRequest(
                index, userProfileDetailsList[index].userGlobal!.id!,
                updatePage: true);
          }
        }
      }
    });
  }

  ///add listener to user media scroll controller
  ///
  addListenerToMediaScrollController(int index) {
    userProfileDetailsList[index].mediaScrollController.addListener(() {
      if (userProfileDetailsList[index].mediaScrollController.hasClients) {
        if (userProfileDetailsList[index]
                .mediaScrollController
                .position
                .pixels ==
            userProfileDetailsList[index]
                .mediaScrollController
                .position
                .maxScrollExtent) {
          if ((userProfileDetailsList[index].mediaPagination?.currentPage ??
                  0) <
              (userProfileDetailsList[index].mediaPagination?.lastPage ?? 0)) {
            getUserMediaRequest(
                index, userProfileDetailsList[index].userGlobal!.id!,
                updatePage: true);
          }
        }
      }
    });
  }

  ///on page view change function
  ///
  onPageViewChange(
      int page, GlobalTimelineModel? globalTimelineModel, int index) {
    int? elementIndex = userProfileDetailsList[index]
        .timelineListing
        ?.indexWhere((element) => element.id == globalTimelineModel?.id);
    if (elementIndex != null && elementIndex != -1) {
      userProfileDetailsList[index]
          .timelineListing?[elementIndex]
          .currentVisibleMedia = page + 1;
    }
    update();
  }

  ///post caption read more on tap to read the complete caption of post
  ///
  readMorePostCaption(GlobalTimelineModel? globalTimelineModel, int index) {
    int? elementIndex = userProfileDetailsList[index]
        .timelineListing
        ?.indexWhere((element) => element.id == globalTimelineModel?.id);
    if (elementIndex != null && elementIndex != -1) {
      userProfileDetailsList.last.timelineListing?[elementIndex].isExpanded =
          true;
    }
    update();
  }

  ///post caption read less on tap to hide the most part of caption
  ///
  readLessPostCaption(GlobalTimelineModel? globalTimelineModel, int index) {
    int? elementIndex = userProfileDetailsList[index]
        .timelineListing!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (elementIndex != null && elementIndex != -1) {
      userProfileDetailsList[index].timelineListing?[elementIndex].isExpanded =
          false;
    }
    update();
  }

  followUnFollowOnTap(
      int index, int? isFollowed, int followableId, int followerableId) async {
    GeneralResponseModel? generalResponseModel;
    if (isFollowed == 1) {
      generalResponseModel = await Get.find<CommonApiController>()
          .unfollowRequest(followableId, followerableId);
    } else if (isFollowed == 0) {
      generalResponseModel = await Get.find<CommonApiController>()
          .followRequest(followableId, followerableId);
    }
    if (generalResponseModel?.status?.success == true) {
      if (isFollowed == 1) {
        userProfileDetailsList[index].userGlobal?.isFollowed = false;
        userProfileDetailsList[index].userGlobal?.followersCount ??= 0;
        userProfileDetailsList[index].userGlobal!.followersCount =
            userProfileDetailsList[index].userGlobal!.followersCount! - 1;
      } else if (isFollowed == 0) {
        userProfileDetailsList[index].userGlobal?.followersCount ??= 0;
        userProfileDetailsList[index].userGlobal?.followersCount =
            userProfileDetailsList[index].userGlobal!.followersCount! + 1;
      }
      addBackToDiscoverOnUnFollow(index);
      Get.find<DiscoverSearchController>().followUnFollowEffectForUsers(
          followableId,
          isUnfollow: isFollowed == 1 ? true : false);
      Get.find<DiscoverSearchController>().update();
      update();
      if (Get.isRegistered<StatesController>()) {
        if (isFollowed == 1) {
          Get.find<StatesController>()
              .followUnFollowEffectForFollowers(followableId, isFollow: false);
          Get.find<StatesController>()
              .followUnFollowEffectForFollowings(followableId, isFollow: false);
        } else {
          Get.find<StatesController>()
              .followUnFollowEffectForFollowers(followableId, isFollow: true);
          Get.find<StatesController>()
              .followUnFollowEffectForFollowings(followableId, isFollow: true);
        }
        Get.find<StatesController>().update();
      }
    }
    update();
  }

  ///add profile back to discover on unfollow
  ///
  addBackToDiscoverOnUnFollow(int index) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();

    try {
      UserGlobal? discoverModel = userProfileDetailsList[index].userGlobal;
      discoverSearchController.discoverMainModel?.suggestedUsers
          ?.add(discoverModel!);
      if (discoverSearchController.searchController.text.isNotEmpty) {
        log(discoverSearchController.searchController.text);
        if (("${userProfileDetailsList[index].userGlobal?.firstName!} ${userProfileDetailsList[index].userGlobal?.lastName!}")
            .toLowerCase()
            .contains(
                discoverSearchController.searchController.text.toLowerCase())) {
          discoverSearchController.discoverSearchModel?.suggestedUsers ??= [];
          discoverSearchController.discoverSearchModel?.suggestedUsers
              ?.add(discoverModel!);
        }
      }

      if ((discoverSearchController.suggestedUsersListing?.length ?? 0) <
          (discoverSearchController.suggestedUsersPagination.currentPage! *
              10)) {
        discoverSearchController.suggestedUsersListing?.add(discoverModel!);
      }
    } catch (e) {
      log("exception in adding back to discover: ${e.toString()}");
    }
    discoverSearchController.update();
  }

  ///get listing of timeline posts
  ///
  getTimelineListingRequest(int index, int id,
      {bool? updatePage = false, isPrivate = false}) async {
    try {
      GeneralResponseModel? generalResponseModel = await UserRepository()
          .getMyTimeLineListing(id,
              page: updatePage!
                  ? (userProfileDetailsList[index]
                          .timelinePagination!
                          .currentPage! +
                      1)
                  : null,
              isPublic: isPrivate == true ? 0 : 1);
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          userProfileDetailsList[index].timelineListing ??= [];
          userProfileDetailsList[index].timelineListing!.addAll(
              List<GlobalTimelineModel>.from(generalResponseModel?.data
                  .map((e) => GlobalTimelineModel.fromJson(e))).toList());
        } else {
          userProfileDetailsList[index].timelineListing =
              List<GlobalTimelineModel>.from(generalResponseModel?.data
                  .map((e) => GlobalTimelineModel.fromJson(e))).toList();
        }
        userProfileDetailsList[index].timelinePagination =
            generalResponseModel?.globalPaginationModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in timeline listing request => ${e.toString()}");
    }
    Util.dismiss();
    userProfileDetailsList[index].timelineListing ??= [];
    update();
  }

  ///get listing of user's uploaded media
  ///
  getUserMediaRequest(int index, int id,
      {bool? updatePage = false, isPrivate = false}) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await UserRepository().getUserMediaRepo(
        id,
        page: updatePage!
            ? (userProfileDetailsList[index].mediaPagination!.currentPage! + 1)
            : null,
      );
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          userProfileDetailsList[index].mediaListing ??= [];
          userProfileDetailsList[index].mediaListing!.addAll(
              List<PostMedia>.from(generalResponseModel?.data
                  .map((e) => PostMedia.fromJson(e))).toList());
        } else {
          userProfileDetailsList[index].mediaListing = List<PostMedia>.from(
                  generalResponseModel?.data.map((e) => PostMedia.fromJson(e)))
              .toList();
        }
        userProfileDetailsList[index].mediaPagination =
            generalResponseModel?.globalPaginationModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in getting user media request"
          " => ${e.toString()}");
    }
    Util.dismiss();
    userProfileDetailsList[index].mediaListing ??= [];
    update();
  }
}
