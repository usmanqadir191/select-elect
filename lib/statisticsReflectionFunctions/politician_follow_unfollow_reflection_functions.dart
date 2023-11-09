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

class PoliticianFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnPoliticians(
      FollowablePlaces followablePlace, UserGlobal user,
      {bool? isUnfollow = false}) {
    if (isUnfollow!) {
      if (followablePlace == FollowablePlaces.generalSearch) {
        politicianUnfollowEffectOnGeneralSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverSeeAll ||
          followablePlace == FollowablePlaces.discoverMain ||
          followablePlace == FollowablePlaces.discoverSearch) {
        politicianUnfollowEffectFromDiscoverSeeAll(user);
        politicianUnfollowEffectOnDiscover(user);
      } else if (followablePlace == FollowablePlaces.politicianDetail) {
        politicianUnfollowEffectOnDiscover(user);
        politicianUnfollowEffectOnGeneralSearch(user);
        politicianUnfollowEffectFromDiscoverSeeAll(user);
        unfollowEffectOnNewsFeed(user);
        unfollowEffectOnPoliticianProfileDetails(user);
      }
    } else {
      if (followablePlace == FollowablePlaces.generalSearch) {
        politicianFollowEffectOnGeneralSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverSearch) {
        politicianFollowEffectOnDiscoverSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverMain) {
        politicianFollowEffectOnDiscoverMain(user);
      } else if (followablePlace == FollowablePlaces.discoverSeeAll) {
        politicianFollowEffectOnDiscoverSeeAll(user);
        politicianFollowEffectOnDiscoverMain(user);
      } else {
        politicianFollowEffectOnGeneralSearch(user);
        politicianFollowEffectOnDiscoverMain(user);
        politicianFollowEffectOnDiscoverSeeAll(user);
        followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        followEffectOnNewsFeed(user.id!);
      }
    }
  }

  ///functions to reflect user's unfollow action
  ///

  ///user unfollow effect from general search
  ///
  static politicianUnfollowEffectOnGeneralSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedPoliticians
        ?.map((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = false;
        element.page?.user?.followersCount =
            (element.page?.user?.followersCount ?? 0) - 1;
      }
    });
  }

  ///unfollow effect on politician details
  ///
  static unfollowEffectOnPoliticianProfileDetails(UserGlobal user) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController =
          Get.find<PoliticianController>();
      politicianController.politicianDetail?.page?.user?.isFollowed = false;
      politicianController.politicianDetail?.page?.user?.followersCount =
          (politicianController.politicianDetail?.page?.user?.followersCount ??
                  0) -
              1;
      politicianController.update();
    }
  }

  ///unfollow effect on discover main, and discover search screen
  ///
  static politicianUnfollowEffectOnDiscover(UserGlobal user) {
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
    if (discoverSearchController.discoverSearchModel != null &&
        discoverSearchController.discoverSearchModel?.suggestedPoliticians !=
            null) {
      discoverSearchController.discoverSearchModel?.suggestedPoliticians ??= [];
      if (user.firstName!
          .startsWith(discoverSearchController.searchController.text)) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.discoverSearchModel?.suggestedPoliticians
            ?.add(DiscoverPolitician(
          politicianDetails: GlobalPoliticianModel(
            id: page?.pageableId,
          ),
          page: page,
          followers: user.followersCount,
        ));
      }
    }
    discoverSearchController.update();
  }

  ///user unfollow effect discover see all users
  ///
  static politicianUnfollowEffectFromDiscoverSeeAll(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedPoliticiansListing != null &&
        discoverSearchController.suggestedPoliticiansListing != null) {
      discoverSearchController.suggestedPoliticiansListing ??= [];
      if (discoverSearchController.suggestedPoliticiansListing!.length <
          discoverSearchController.suggestedPoliticiansPagination.currentPage! *
              10) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.suggestedPoliticiansListing!.add(
            DiscoverPolitician(
                politicianDetails: GlobalPoliticianModel(id: page?.pageableId),
                page: page,
                followers: user.followersCount));
      }
      discoverSearchController.update();
    }
  }

  ///check for unfollow effect in news feed if user
  ///unfollow a politician which exits in user's newsfeed
  static unfollowEffectOnNewsFeed(UserGlobal user) {
    HomeController homeController = Get.find<HomeController>();
    homeController.newsFeedListing?.every((element) {
      if (element.user?.id == user.id) {
        element.user?.isFollowed = false;
        element.user?.followersCount = (element.user?.followersCount ?? 0) - 1;
      }
      homeController.update();
      return true;
    });
  }

  ///user follow effect functions
  ///

  ///politician follow effect on discover search
  ///
  static politicianFollowEffectOnDiscoverSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedPoliticians
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    discoverSearchController.update();
  }

  ///politician follow effect on discover search
  ///
  static politicianFollowEffectOnGeneralSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedPoliticians
        ?.map((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = true;
        element.page?.user?.followersCount =
            (element.page?.user?.followersCount ?? 0) + 1;
      }
    });
    politicianFollowEffectOnDiscoverMain(user);
    discoverSearchController.update();
  }

  ///politician follow effect on discover main model
  ///
  static politicianFollowEffectOnDiscoverMain(UserGlobal user) {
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
  static politicianFollowEffectOnDiscoverSeeAll(UserGlobal user) {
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
  static followUnFollowEffectOnUSerFollowingsList({bool? isUnfollow = false}) {
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      log("in profile view followings counter setter");
      if (isUnfollow!) {
        Get.find<ProfileViewController>()
            .userProfileDetailsList
            .last
            .userGlobal
            ?.followingsCount = (Get.find<ProfileViewController>()
                    .userProfileDetailsList
                    .last
                    .userGlobal!
                    .followingsCount ??
                0) -
            1;
      } else {
        Get.find<ProfileViewController>()
            .userProfileDetailsList
            .last
            .userGlobal
            ?.followingsCount = (Get.find<ProfileViewController>()
                    .userProfileDetailsList
                    .last
                    .userGlobal!
                    .followingsCount ??
                0) +
            1;
      }
      Get.find<ProfileViewController>().update();
    }
    if (Get.isRegistered<StatesController>()) {
      log("in states followings counter setter");
      if (isUnfollow!) {
        Get.find<StatesController>().statisticsData.last.followingsCount =
            Get.find<StatesController>().statisticsData.last.followingsCount! -
                1;
      } else {
        Get.find<StatesController>().statisticsData.last.followingsCount =
            Get.find<StatesController>().statisticsData.last.followingsCount! +
                1;
      }
      Get.find<StatesController>().update();
    }
  }

  ///check for follow effect in news feed if user
  ///follow a politician which exits in user's newsfeed
  static followEffectOnNewsFeed(int followId) {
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
  static followEffectOnPoliticianProfileDetails(UserGlobal user) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController =
          Get.find<PoliticianController>();
      politicianController.politicianDetail?.page?.user?.isFollowed = true;
      politicianController.politicianDetail?.page?.user?.followersCount =
          (politicianController.politicianDetail?.page?.user?.followersCount ??
                  0) +
              1;
      politicianController.update();
    }
  }
}
