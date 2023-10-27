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
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/repositories/user_repository.dart';
import 'package:select_elect/utils/util.dart';

class ProfileViewController extends GetxController
    with GetSingleTickerProviderStateMixin {
  RxBool isPublicView = false.obs;
  RxBool isProfileLocked = false.obs;
  Rx<UserGlobal> userGlobal = UserGlobal().obs;

  late TabController timelineInfoTabController;
  ScrollController? scrollController = ScrollController();
  ScrollController mediaScrollController = ScrollController();
  ScrollController timelineScrollController = ScrollController();
  RxBool isSeeMoreAbout = false.obs;
  RxBool isProfileScroll = false.obs;

  GlobalPaginationModel? timelinePagination = GlobalPaginationModel();
  GlobalPaginationModel? mediaPagination = GlobalPaginationModel();
  GlobalPaginationModel? myTimelinePagination = GlobalPaginationModel();
  GlobalPaginationModel? myMediaPagination = GlobalPaginationModel();
  List<GlobalTimelineModel>? myTimelineListing;
  List<PostMedia>? myMediaListing;
  List<GlobalTimelineModel>? timelineListing;
  List<PostMedia>? mediaListing;

  @override
  Future<void> onInit() async {
    setUserModel();
    timelineInfoTabController = TabController(length: 4, vsync: this);
    listenToUserProfileScrollingState();
    addListenerToTimelineScrollController();
    addListenerToMediaScrollController();
    super.onInit();
  }

  ///function to add listener to listen the
  ///profile scrolling state
  listenToUserProfileScrollingState() {
    scrollController!.addListener(() {
      if (scrollController!.position.userScrollDirection ==
          ScrollDirection.forward) {
        isProfileScroll.value = false;
        update();
      }
      if (scrollController!.position.userScrollDirection ==
          ScrollDirection.reverse) {
        isProfileScroll.value = true;
        update();
      }
    });
  }

  ///function to change the user about state
  ///expand to collapse or collapse to expand
  updateUserAboutSeeMore() {
    isSeeMoreAbout.value = !isSeeMoreAbout.value;
    update();
  }

  ///function to update timeline info selected tab index
  updateTimelineInfoTab(int index) {
    timelineInfoTabController.index = index;
    update();
  }

  ///change profile view type
  toggleProfileViewType(bool value) {
    isPublicView.value = value;
    update();
  }

  ///set user model value
  ///
  setUserModel() {
    userGlobal.value = Get.find<UserController>().userModel.value;
    update();
  }

  ///add listener to user timeline scroll controller
  ///
  addListenerToTimelineScrollController() {
    timelineScrollController.addListener(() {
      if (timelineScrollController.hasClients) {
        if (timelineScrollController.position.pixels ==
            timelineScrollController.position.maxScrollExtent) {
          if ((timelinePagination?.currentPage ?? 0) <
              (timelinePagination?.lastPage ?? 0)) {
            getTimelineListingRequest(userGlobal.value.id!, updatePage: true);
          }
        }
      }
    });
  }

  ///add listener to user media scroll controller
  ///
  addListenerToMediaScrollController() {
    mediaScrollController.addListener(() {
      if (mediaScrollController.hasClients) {
        if (mediaScrollController.position.pixels ==
            mediaScrollController.position.maxScrollExtent) {
          if ((mediaPagination?.currentPage ?? 0) <
              (mediaPagination?.lastPage ?? 0)) {
            getUserMediaRequest(userGlobal.value.id!, updatePage: true);
          }
        }
      }
    });
  }

  ///on page view change function
  ///
  onPageViewChange(int page, GlobalTimelineModel? globalTimelineModel) {
    int? index = timelineListing!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelineListing?[index].currentVisibleMedia = page + 1;
    }
    update();
  }

  ///post caption read more on tap to read the complete caption of post
  ///
  readMorePostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = timelineListing!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelineListing?[index].isExpanded = true;
    }
    update();
  }

  ///post caption read less on tap to hide the most part of caption
  ///
  readLessPostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = timelineListing!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      timelineListing?[index].isExpanded = false;
    }
    update();
  }

  ///user states on taps¬
  ///
  ///likes listing on tap
  ///
  followingsOnTap() {
    Get.find<UserController>().timelineInfoTabController.animateTo(1);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = userGlobal.value.id!;
    Get.find<StatesController>().updateUserStatesTotalCount(userGlobal.value);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Volunteered.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    );
  }

  ///likes listing on tap
  ///
  endorsedOnTap() {
    Get.find<UserController>().timelineInfoTabController.animateTo(2);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = userGlobal.value.id!;
    Get.find<StatesController>().updateUserStatesTotalCount(userGlobal.value);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Endorsements.name, type: PageTypeEnums.User.name);

    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    );
  }

  ///followers Listing On tap
  ///
  followersOnTap() {
    Get.find<UserController>().timelineInfoTabController.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = userGlobal.value.id!;
    Get.find<StatesController>().updateUserStatesTotalCount(userGlobal.value);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Volunteers.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    );
  }

  ///likes listing on tap
  ///
  volunteeredONTap() {
    Get.find<UserController>().timelineInfoTabController.animateTo(3);
    Get.put(StatesController());
    Get.find<StatesController>().currentId = userGlobal.value.id!;
    Get.find<StatesController>().updateUserStatesTotalCount(userGlobal.value);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Volunteered.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.value.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    );
  }

  followUnFollowOnTap(
      int? isFollowed, int followableId, int followerableId) async {
    GeneralResponseModel? generalResponseModel;
    if (isFollowed == 1) {
      generalResponseModel = await Get.find<CommonApiController>()
          .unfollowRequest(
              PageTypeEnums.User.name, followableId, followerableId);
    } else if (isFollowed == 0) {
      generalResponseModel = await Get.find<CommonApiController>()
          .followRequest(PageTypeEnums.User.name, followableId, followerableId);
    }
    if (generalResponseModel?.status?.success == true) {
      if (isFollowed == 1) {
        userGlobal.value.isFollowed = false;
        userGlobal.value.followersCount ??= 0;
        userGlobal.value.followersCount = userGlobal.value.followersCount! - 1;
      } else if (isFollowed == 0) {
        userGlobal.value.isFollowed = true;
        userGlobal.value.followersCount ??= 0;
        userGlobal.value.followersCount = userGlobal.value.followersCount! + 1;
      }
      addBackToDiscoverOnUnFollow();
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
  addBackToDiscoverOnUnFollow() {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();

    try {
      UserGlobal? discoverModel = userGlobal.value;
      discoverSearchController.discoverMainModel?.suggestedUsers
          ?.add(discoverModel);
      if (discoverSearchController.searchController.text.isNotEmpty) {
        log(discoverSearchController.searchController.text);
        if (("${userGlobal.value.firstName!} ${userGlobal.value.lastName!}")
            .toLowerCase()
            .contains(
                discoverSearchController.searchController.text.toLowerCase())) {
          discoverSearchController.discoverSearchModel?.suggestedUsers ??= [];
          discoverSearchController.discoverSearchModel?.suggestedUsers
              ?.add(discoverModel);
        }
      }

      if ((discoverSearchController.suggestedUsersListing?.length ?? 0) <
          (discoverSearchController.suggestedUsersPagination.currentPage! *
              10)) {
        discoverSearchController.suggestedUsersListing?.add(discoverModel);
      }
    } catch (e) {
      log("exception in adding back to discover: ${e.toString()}");
    }
    discoverSearchController.update();
  }

  ///get listing of timeline posts
  ///
  getTimelineListingRequest(int id,
      {bool? updatePage = false, isPrivate = false}) async {
    try {
      GeneralResponseModel? generalResponseModel = await UserRepository()
          .getMyTimeLineListing(id,
              page: updatePage! ? (timelinePagination!.currentPage! + 1) : null,
              isPublic: isPrivate == true ? 0 : 1);
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          timelineListing ??= [];
          timelineListing!.addAll(List<GlobalTimelineModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalTimelineModel.fromJson(e))).toList());
          if (isPrivate!) {
            myTimelineListing ??= [];
            myTimelineListing!.addAll(List<GlobalTimelineModel>.from(
                generalResponseModel?.data
                    .map((e) => GlobalTimelineModel.fromJson(e))).toList());
            myTimelinePagination = generalResponseModel?.globalPaginationModel;
          }
        } else {
          timelineListing = List<GlobalTimelineModel>.from(generalResponseModel
              ?.data
              .map((e) => GlobalTimelineModel.fromJson(e))).toList();
          if (isPrivate!) {
            myTimelineListing = List<GlobalTimelineModel>.from(
                generalResponseModel?.data
                    .map((e) => GlobalTimelineModel.fromJson(e))).toList();
            myTimelinePagination = generalResponseModel?.globalPaginationModel;
          }
        }
        timelinePagination = generalResponseModel?.globalPaginationModel;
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
    timelineListing ??= [];
    myTimelineListing ??= [];
    update();
  }

  ///get listing of user's uploaded media
  ///
  getUserMediaRequest(int id,
      {bool? updatePage = false, isPrivate = false}) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await UserRepository().getUserMediaRepo(
        id,
        page: updatePage! ? (mediaPagination!.currentPage! + 1) : null,
      );
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          mediaListing ??= [];
          mediaListing!.addAll(List<PostMedia>.from(
                  generalResponseModel?.data.map((e) => PostMedia.fromJson(e)))
              .toList());
          if (isPrivate!) {
            myMediaListing ??= [];
            myMediaListing!.addAll(List<PostMedia>.from(generalResponseModel
                ?.data
                .map((e) => PostMedia.fromJson(e))).toList());
            myMediaPagination = generalResponseModel?.globalPaginationModel;
          }
        } else {
          mediaListing = List<PostMedia>.from(
                  generalResponseModel?.data.map((e) => PostMedia.fromJson(e)))
              .toList();
          if (isPrivate!) {
            myMediaListing = List<PostMedia>.from(generalResponseModel?.data
                .map((e) => PostMedia.fromJson(e))).toList();
            myMediaPagination = generalResponseModel?.globalPaginationModel;
          }
        }
        mediaPagination = generalResponseModel?.globalPaginationModel;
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
    mediaListing ??= [];
    myMediaListing ??= [];
    update();
  }
}
