import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/local_data_maintain_functions/user_follow_unfollow_functions.dart';
import 'package:select_elect/model/global/user_global.dart';

class OrganizationFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnOrganizations(
      FollowablePlaces followablePlace, UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    organizationFollowUnfollowEffectOnGeneralSearch(user, response);
    organizationUnfollowEffectFromDiscoverSeeAll(user, response);
    organizationUnfollowEffectOnDiscover(user, response);
    followUnfollowEffectOnNewsFeed(user, response);
    unfollowEffectOnOrganizationProfileDetails(user, response);
    UserFollowUnfollowReflectionFunctions
        .followUnFollowEffectOnUserFollowingsList(user, response,
            isUnfollow: isUnfollow);
    UserFollowUnfollowReflectionFunctions
        .followUnFollowEffectOnUserFollowingsCount(user, response,
            isUnfollow: isUnfollow);
    followUnfollowEffectOnFollowedOrganizations(user, response);
  }

  ///functions to reflect organization's unfollow action
  ///

  ///organizations unfollow effect from general search
  ///
  static organizationFollowUnfollowEffectOnGeneralSearch(
      UserGlobal user, UserGlobal response) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedOrganizations
        ?.every((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = response.isFollowed;
        element.page?.user?.followersCount = response.followersCount;
      }
      return true;
    });
    discoverSearchController.update();
  }

  ///unfollow effect on organization details
  ///
  static unfollowEffectOnOrganizationProfileDetails(
      UserGlobal user, UserGlobal response) {
    log("un follow on organization profile details");
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.partyDetail?.page?.user?.isFollowed = response.isFollowed;
      partyController.partyDetail?.page?.user?.followersCount =
          response.followersCount;
      partyController.update();
    }
  }

  ///check for unfollow effect on followed parties if user
  ///unfollow an party which exits in followed parties
  static followUnfollowEffectOnFollowedOrganizations(
      UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<PartyController>() &&
        (Get.find<PartyController>().followingOrganizations?.isNotEmpty ??
            false)) {
      PartyController partyController = Get.find<PartyController>();
      partyController.followingOrganizations?.every((element) {
        if (element.id == response.id) {
          element.isFollowed = response.isFollowed;
          element.followersCount = response.followersCount;
        }
        return true;
      });
      partyController.update();
    }
  }

  ///unfollow effect on discover main, and discover search screen
  ///
  static organizationUnfollowEffectOnDiscover(
      UserGlobal user, UserGlobal response) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedOrganizations !=
            null) {
      if (discoverSearchController
              .discoverMainModel?.suggestedOrganizations?.isNotEmpty ??
          false) {
        discoverSearchController.discoverMainModel?.suggestedOrganizations
            ?.every((element) {
          if (element.page?.user?.id == response.id) {
            element.page?.user?.isFollowed = response.isFollowed;
            element.page?.user?.followersCount = response.followersCount;
          }
          return true;
        });
      }
    }
    discoverSearchController.update();
  }

  ///organization unfollow effect discover see all parties
  ///
  static organizationUnfollowEffectFromDiscoverSeeAll(
      UserGlobal user, UserGlobal response) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedOrganizationsListing != null &&
        (discoverSearchController.suggestedOrganizationsListing?.isNotEmpty ??
            false)) {
      discoverSearchController.suggestedOrganizationsListing?.every((element) {
        if (element.page?.user?.id == response.id) {
          element.page?.user?.isFollowed = response.isFollowed;
          element.page?.user?.followersCount = response.followersCount;
        }
        return true;
      });
      discoverSearchController.update();
    }
  }

  ///check for unfollow effect in news feed if user
  ///unfollow an organization which exits in user's newsfeed
  static followUnfollowEffectOnNewsFeed(UserGlobal user, UserGlobal response) {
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
