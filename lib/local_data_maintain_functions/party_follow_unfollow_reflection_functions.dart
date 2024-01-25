import 'dart:developer';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/local_data_maintain_functions/user_follow_unfollow_functions.dart';
import 'package:select_elect/model/global/user_global.dart';

class PartyFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnParties(
      FollowablePlaces followablePlace, UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    partyFollowUnfollowEffectOnGeneralSearch(user, response);
    partyFollowUnfollowEffectFromDiscoverSeeAll(user, response);
    partyFollowUnfollowEffectOnDiscover(user, response);
    followUnfollowEffectOnNewsFeed(user, response);
    UserFollowUnfollowReflectionFunctions
        .followUnFollowEffectOnUserFollowingsList(user, response,
            isUnfollow: isUnfollow);
    UserFollowUnfollowReflectionFunctions
        .followUnFollowEffectOnUserFollowingsCount(user, response,
            isUnfollow: isUnfollow);
    unfollowEffectOnFollowedParties(user, response);
    followUnfollowEffectOnPartyProfileDetails(user, response);
  }

  ///functions to reflect party's unfollow action
  ///

  ///party unfollow effect from general search
  ///
  static partyFollowUnfollowEffectOnGeneralSearch(
      UserGlobal user, UserGlobal response) {
    log("unfollow general search");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedParties
        ?.every((element) {
      log("un follow in general search every");
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = response.isFollowed;
        element.page?.user?.followersCount = response.followersCount;
      }
      discoverSearchController.update();
      return true;
    });
  }

  ///unfollow effect on party details
  ///
  static followUnfollowEffectOnPartyProfileDetails(
      UserGlobal user, UserGlobal response) {
    log("unfollow profile details");
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.partyDetail?.page?.user?.isFollowed = response.isFollowed;
      partyController.partyDetail?.page?.user?.followersCount =
          response.followersCount;
      partyController.update();
    }
  }

  ///unfollow effect on discover main, and discover search screen
  ///
  static partyFollowUnfollowEffectOnDiscover(
      UserGlobal user, UserGlobal response) {
    log("unfollow on discover");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedParties != null) {
      discoverSearchController.discoverMainModel?.suggestedParties
          ?.every((element) {
        if (element.page?.user?.id == response.id) {
          element.page?.user?.isFollowed = response.isFollowed;
          element.page?.user?.followersCount = response.followersCount;
        }
        return true;
      });
    }
    discoverSearchController.update();
  }

  ///check for unfollow effect on followed parties if user
  ///unfollow an party which exits in followed parties
  static unfollowEffectOnFollowedParties(UserGlobal user, UserGlobal response) {
    log("unfollow on followed parties");
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.followingParties?.every((element) {
        if (element.id == response.id) {
          element.isFollowed = response.isFollowed;
          element.followersCount = response.followersCount;
        }
        return true;
      });
      partyController.update();
    }
  }

  ///party unfollow effect discover see all parties
  ///
  static partyFollowUnfollowEffectFromDiscoverSeeAll(
      UserGlobal user, UserGlobal response) {
    log("unfollow on discover see all");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedPartiesListing != null) {
      discoverSearchController.suggestedPartiesListing!.every((element) {
        if (element.page?.user?.id == response.id) {
          element.page?.user?.isFollowed = response.isFollowed;
          element.page?.user?.followersCount = response.followersCount;
        }
        return true;
      });
    }
    discoverSearchController.update();
  }

  ///check for unfollow effect in news feed if user
  ///unfollow a party which exits in user's newsfeed
  static followUnfollowEffectOnNewsFeed(UserGlobal user, UserGlobal response) {
    log("unfollow on news feed");
    HomeController homeController = Get.find<HomeController>();
    homeController.newsFeedListing?.every((element) {
      if (element.user?.id == user.id) {
        element.user?.isFollowed = response.isFollowed;
        element.user?.followersCount = response.followersCount;
      }
      homeController.update();
      return true;
    });
  }
}
