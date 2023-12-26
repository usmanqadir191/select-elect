import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/discover/discover_politician.dart';
import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/statisticsReflectionFunctions/user_follow_unfollow_functions.dart';

class PoliticianFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnPoliticians(
      FollowablePlaces followablePlace, UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    if (isUnfollow!) {
      if (followablePlace == FollowablePlaces.generalSearch ||
          Get.find<DiscoverSearchController>().isGeneralSearch.isTrue) {
        politicianUnfollowEffectOnGeneralSearch(user, response);
      } else {
        politicianUnfollowEffectOnDiscoverSearch(user, response);
      }
      politicianUnfollowEffectOnDiscoverMain(user, response);
      politicianUnfollowEffectFromDiscoverSeeAll(user, response);
      unfollowEffectOnPoliticianProfileDetails(user, response);
      UserFollowUnfollowReflectionFunctions
          .followUnFollowEffectOnUserFollowingsList(user, response,
              isUnfollow: true);
      UserFollowUnfollowReflectionFunctions
          .followUnFollowEffectOnUserFollowingsCount(user, response,
              isUnfollow: true);
      unfollowEffectOnFollowedPoliticians(user, response);
    } else {
      if (followablePlace == FollowablePlaces.generalSearch ||
          Get.find<DiscoverSearchController>().isGeneralSearch.isTrue) {
        politicianFollowEffectOnGeneralSearch(user, response);
      } else {
        politicianFollowEffectOnDiscoverSearch(user, response);
      }
      politicianFollowEffectOnDiscoverMain(user, response);
      politicianFollowEffectOnDiscoverSeeAll(user, response);
      UserFollowUnfollowReflectionFunctions
          .followUnFollowEffectOnUserFollowingsList(user, response);
      UserFollowUnfollowReflectionFunctions
          .followUnFollowEffectOnUserFollowingsCount(user, response);
      followEffectOnPoliticianProfileDetails(user, response);
    }
  }

  ///functions to reflect user's unfollow action
  ///

  ///user unfollow effect from general search
  ///
  static politicianUnfollowEffectOnGeneralSearch(
      UserGlobal user, UserGlobal response) {
    log(" in general search");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedPoliticians
        ?.every((element) {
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
  static unfollowEffectOnPoliticianProfileDetails(
      UserGlobal user, UserGlobal response) {
    log(" in profile details");
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController =
          Get.find<PoliticianController>();
      politicianController.politicianDetail?.page?.user = response;
      politicianController.update();
    }
  }

  ///check for unfollow effect on followed politicians if user
  ///unfollow an politician which exits in followed politicians
  static unfollowEffectOnFollowedPoliticians(
      UserGlobal user, UserGlobal response) {
    log(" in followed politicians");
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController =
          Get.find<PoliticianController>();
      politicianController.followingPoliticians
          ?.removeWhere((element) => element.id == user.id);
      politicianController.update();
    }
  }

  ///unfollow effect on discover main, and discover search screen
  ///
  static politicianUnfollowEffectOnDiscoverMain(
      UserGlobal user, UserGlobal response) {
    log(" in on discover main");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedPoliticians !=
            null) {
      discoverSearchController.discoverMainModel?.suggestedPoliticians ??= [];
      if (discoverSearchController
              .discoverMainModel!.suggestedPoliticians!.length <
          10) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.discoverMainModel?.suggestedPoliticians
            ?.add(DiscoverPolitician(
          politicianDetails: GlobalPoliticianModel(id: page?.pageableId),
          page: page,
          followers: user.followersCount,
        ));
      }
    }
    discoverSearchController.update();
  }

  ///unfollow effect on discover search screen
  ///
  static politicianUnfollowEffectOnDiscoverSearch(
      UserGlobal user, UserGlobal response) {
    log(" in discover search");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverSearchModel != null &&
        discoverSearchController.discoverSearchModel?.suggestedPoliticians !=
            null) {
      discoverSearchController.discoverSearchModel?.suggestedPoliticians ??= [];
      if (user.firstName!
          .startsWith(discoverSearchController.searchController.text)) {
        Page? page = user.page;
        page?.user = user;
        page?.user?.followersCount = response.followersCount ?? 0;
        page?.user?.isFollowed = response.isFollowed ?? false;
        discoverSearchController.discoverSearchModel?.suggestedPoliticians
            ?.add(DiscoverPolitician(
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
  static politicianUnfollowEffectFromDiscoverSeeAll(
      UserGlobal user, UserGlobal response) {
    log(" in discover see all");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedPoliticiansListing != null &&
        discoverSearchController.suggestedPoliticiansListing != null) {
      discoverSearchController.suggestedPoliticiansListing ??= [];
      if (discoverSearchController.suggestedPoliticiansListing!.length <
          discoverSearchController.suggestedPoliticiansPagination.currentPage! *
              10) {
        Page? page = user.page;
        page?.user = response;
        discoverSearchController.suggestedPoliticiansListing!.add(
            DiscoverPolitician(
                politicianDetails: GlobalPoliticianModel(id: page?.pageableId),
                page: page,
                followers: response.followersCount ?? 0));
      }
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
        element.user = user;
      }
      homeController.update();
      return true;
    });
  }

  ///user follow effect functions
  ///

  ///politician follow effect on discover search
  ///
  static politicianFollowEffectOnDiscoverSearch(
      UserGlobal user, UserGlobal response) {
    log(" in follow discover search");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedPoliticians
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    discoverSearchController.update();
  }

  ///politician follow effect on discover search
  ///
  static politicianFollowEffectOnGeneralSearch(
      UserGlobal user, UserGlobal response) {
    log(" in follow effect general search");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedPoliticians
        ?.every((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = true;
        element.page?.user?.followersCount =
            (element.page?.user?.followersCount ?? 0) + 1;
      }
      discoverSearchController.update();
      return true;
    });
  }

  ///politician follow effect on discover main model
  ///
  static politicianFollowEffectOnDiscoverMain(
      UserGlobal user, UserGlobal response) {
    log(" in follow effect discover main");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverMainModel?.suggestedPoliticians
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    if (discoverSearchController
            .discoverMainModel!.suggestedPoliticians!.length <
        10) {
      discoverSearchController.getDiscoverMainData(isGeneralSearch: false);
    }
    discoverSearchController.update();
  }

  ///user follow effect on discover see all users model
  ///
  static politicianFollowEffectOnDiscoverSeeAll(
      UserGlobal user, UserGlobal response) {
    log(" in follow effect see all");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.suggestedPoliticiansListing
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    if (discoverSearchController.suggestedPoliticiansListing != null &&
        discoverSearchController.suggestedPoliticiansListing!.isNotEmpty) {
      if (discoverSearchController.suggestedPoliticiansListing!.length < 10) {
        discoverSearchController.getSuggestedSeeAllListing(
            updatePage: false, pageType: PageTypeEnums.Politician.name);
      }
    }
    discoverSearchController.update();
  }

  ///followUnfollowEffectOnFollowingsListing
  ///
  static followUnFollowEffectOnUSerFollowingsList(
      UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    log(" in follow effect in following listing");
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      ProfileViewController profileViewController =
          Get.find<ProfileViewController>();
      log("in profile view followings counter setter");
      if (isUnfollow!) {
        profileViewController.userProfileDetailsList.map((e) {
          if (e.userGlobal?.id == user.id) {
            e.userGlobal?.followersCount =
                (e.userGlobal?.followersCount ?? 0) - 1;
            e.userGlobal?.isFollowed = false;
          }
          profileViewController.update();
        });
        if (Get.isRegistered<StatesController>()) {
          StatesController statesController = StatesController();
          statesController.statisticsData.map((e) {
            if (e.userId == user.id) {
              statesController.statisticsData.every((e) {
                e.followings?.removeWhere((element) => element.id == user.id);
                statesController.update();
                return true;
              });
            }
          });
        }
      } else {
        profileViewController.userProfileDetailsList.map((e) {
          if (e.userGlobal?.id == user.id) {
            e.userGlobal?.followersCount =
                (e.userGlobal?.followersCount ?? 0) + 1;
            e.userGlobal?.isFollowed = true;
          }
          profileViewController.update();
        });
        if (Get.isRegistered<StatesController>()) {
          StatesController statesController = StatesController();
          statesController.statisticsData.map((e) {
            if (e.userId == user.id) {
              statesController.statisticsData.every((e) {
                e.followings?.add(user);
                return true;
              });
              statesController.update();
            }
          });
          Get.find<StatesController>().update();
        }
      }
    }
  }

  ///check for follow effect in news feed if user
  ///follow a politician which exits in user's newsfeed
  static followEffectOnNewsFeed(int followId, UserGlobal response) {
    log(" in follow effect news feed");
    HomeController homeController = Get.find<HomeController>();
    homeController.newsFeedListing?.every((element) {
      if (element.user?.id == followId) {
        element.user?.isFollowed = true;
        element.user?.followersCount = (element.user?.followersCount ?? 0) + 1;
      }
      homeController.update();
      return true;
    });
  }

  ///follow effect on politician details
  ///
  static followEffectOnPoliticianProfileDetails(
      UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController =
          Get.find<PoliticianController>();
      politicianController.politicianDetailList.every((element) {
        if (element.userId == user.id) {
          element.politicianDetailModel.page?.user?.isFollowed =
              response.isFollowed;
          element.politicianDetailModel.page?.user?.followersCount =
              response.followersCount;
        }
        return true;
      });
      politicianController.update();
    }
  }
}
