import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/local_data_maintain_functions/user_follow_unfollow_functions.dart';
import 'package:select_elect/model/global/discover/discover_politician.dart';
import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

class PoliticianFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnPoliticians(
      FollowablePlaces followablePlace, UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    politicianFollowUnfollowEffectOnGeneralSearch(user, response);
    politicianFollowUnfollowEffectOnDiscoverMain(user, response);
    politicianFollowUnfollowEffectFromDiscoverSeeAll(user, response);
    followUnfollowEffectOnPoliticianProfileDetails(user, response);
    UserFollowUnfollowReflectionFunctions.followUnFollowEffectOnUserFollowingsList(user, response,
        isUnfollow: isUnfollow);
    UserFollowUnfollowReflectionFunctions.followUnFollowEffectOnUserFollowingsCount(user, response,
        isUnfollow: isUnfollow);
    unfollowFollowEffectOnFollowedPoliticians(user, response);
    unfollowFollowEffectOnAssociatedPoliticians(user, response);
  }

  ///functions to reflect user's unfollow action
  ///

  ///user unfollow effect from general search
  ///
  static politicianFollowUnfollowEffectOnGeneralSearch(UserGlobal user, UserGlobal response) {
    log(" in general search");
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedPoliticians?.every((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = response.isFollowed ?? false;
        element.page?.user?.followersCount = response.followersCount ?? 0;
      }
      discoverSearchController.update();
      return true;
    });
  }

  ///unfollow effect on politician details
  ///
  static followUnfollowEffectOnPoliticianProfileDetails(UserGlobal user, UserGlobal response) {
    log(" in profile details");
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      if (politicianController.politicianDetailList.isNotEmpty) {
        politicianController.politicianDetailList.last.politicianDetailModel.page?.user
            ?.isFollowed = response.isFollowed;
        politicianController.politicianDetailList.last.politicianDetailModel.page?.user
            ?.followersCount = response.followersCount;
        politicianController.update();
      }
    }
  }

  ///check for unfollow effect on followed politicians if user
  ///unfollow an politician which exits in followed politicians
  static unfollowFollowEffectOnFollowedPoliticians(UserGlobal user, UserGlobal response) {
    log(" in followed politicians");
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      politicianController.followingPoliticians?.every((element) {
        if (element.id == response.id) {
          element.isFollowed = response.isFollowed;
          element.followersCount = response.followersCount;
        }
        return true;
      });
      politicianController.update();
    }
  }

  ///check for unfollow effect on associated politicians if user
  ///unfollow/follow a politician which exits in associated politicians
  static unfollowFollowEffectOnAssociatedPoliticians(UserGlobal user, UserGlobal response) {
    log(" in associated politicians");
    if (Get.isRegistered<PartyController>()) {
      log(" in associated politicians");
      PartyController partyController = Get.find<PartyController>();
      partyController.associatedPoliticians?.every((element) {
        if (element.user?.id == response.id) {
          element.user?.isFollowed = response.isFollowed;
          element.user?.followersCount = response.followersCount;
        }
        return true;
      });
      partyController.update();
    }
  }

  ///unfollow effect on discover main, and discover search screen
  ///
  static politicianFollowUnfollowEffectOnDiscoverMain(UserGlobal user, UserGlobal response) {
    log(" in on discover main");
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedPoliticians != null) {
      discoverSearchController.discoverMainModel?.suggestedPoliticians ??= [];
      discoverSearchController.discoverMainModel!.suggestedPoliticians!.every((element) {
        if (element.page?.user?.id == response.id) {
          element.page?.user?.isFollowed = response.isFollowed;
          element.page?.user?.followersCount = response.followersCount;
        }
        return true;
      });
    }
    discoverSearchController.update();
  }

  ///unfollow effect on discover search screen
  ///
  static politicianUnfollowEffectOnDiscoverSearch(UserGlobal user, UserGlobal response) {
    log(" in discover search");
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverSearchModel != null &&
        discoverSearchController.discoverSearchModel?.suggestedPoliticians != null) {
      discoverSearchController.discoverSearchModel?.suggestedPoliticians ??= [];
      if (user.firstName!.startsWith(discoverSearchController.searchController.text)) {
        Page? page = user.page;
        page?.user = user;
        page?.user?.followersCount = response.followersCount ?? 0;
        page?.user?.isFollowed = response.isFollowed ?? false;
        discoverSearchController.discoverSearchModel?.suggestedPoliticians?.add(DiscoverPolitician(
          politicianDetails: GlobalPoliticianModel(
            id: page?.pageableId,
          ),
          page: page,
          followers: page?.user?.followersCount,
        ));
      }
    }
    discoverSearchController.update();
  }

  ///user unfollow effect discover see all users
  ///
  static politicianFollowUnfollowEffectFromDiscoverSeeAll(UserGlobal user, UserGlobal response) {
    log(" in discover see all => ${response.isFollowed}");
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedPoliticiansListing != null &&
        (discoverSearchController.suggestedPoliticiansListing?.isNotEmpty ?? false)) {
      discoverSearchController.suggestedPoliticiansListing?.every((element) {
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
  ///unfollow a politician which exits in user's newsfeed
  static unfollowEffectOnNewsFeed(UserGlobal user, UserGlobal response) {
    log(" in news feed");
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
