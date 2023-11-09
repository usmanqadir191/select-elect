import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/discover/discover_party_model.dart';
import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

class PartyFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnParties(
      FollowablePlaces followablePlace, UserGlobal user,
      {bool? isUnfollow = false}) {
    if (isUnfollow!) {
      if (followablePlace == FollowablePlaces.generalSearch) {
        partyUnfollowEffectOnGeneralSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverSeeAll ||
          followablePlace == FollowablePlaces.discoverMain ||
          followablePlace == FollowablePlaces.discoverSearch) {
        partyUnfollowEffectFromDiscoverSeeAll(user);
        partyUnfollowEffectOnDiscover(user);
      } else if (followablePlace == FollowablePlaces.politicianDetail) {
        partyUnfollowEffectOnDiscover(user);
        partyUnfollowEffectOnGeneralSearch(user);
        partyUnfollowEffectFromDiscoverSeeAll(user);
        unfollowEffectOnNewsFeed(user);
        unfollowEffectOnPartyProfileDetails(user);
      }
    } else {
      if (followablePlace == FollowablePlaces.generalSearch) {
        partyFollowEffectOnGeneralSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverSearch) {
        partyFollowEffectOnDiscoverSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverMain) {
        partyFollowEffectOnDiscoverMain(user);
      } else if (followablePlace == FollowablePlaces.discoverSeeAll) {
        partyFollowEffectOnDiscoverSeeAll(user);
        partyFollowEffectOnDiscoverMain(user);
      } else {
        partyFollowEffectOnGeneralSearch(user);
        partyFollowEffectOnDiscoverMain(user);
        partyFollowEffectOnDiscoverSeeAll(user);
        followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        followEffectOnNewsFeed(user.id!);
      }
    }
  }

  ///functions to reflect party's unfollow action
  ///

  ///party unfollow effect from general search
  ///
  static partyUnfollowEffectOnGeneralSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedParties
        ?.map((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = false;
        element.page?.user?.followersCount =
            (element.page?.user?.followersCount ?? 0) - 1;
      }
    });
  }

  ///unfollow effect on party details
  ///
  static unfollowEffectOnPartyProfileDetails(UserGlobal user) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.partyDetail?.page?.user?.isFollowed = false;
      partyController.partyDetail?.page?.user?.followersCount =
          (partyController.partyDetail?.page?.user?.followersCount ?? 0) - 1;
      partyController.update();
    }
  }

  ///unfollow effect on discover main, and discover search screen
  ///
  static partyUnfollowEffectOnDiscover(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedParties != null) {
      discoverSearchController.discoverMainModel?.suggestedParties ??= [];
      if (discoverSearchController.discoverMainModel!.suggestedParties!.length <
          10) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.discoverMainModel?.suggestedParties
            ?.add(DiscoverPartyModel(
          details: GlobalVendorModel(id: page?.pageableId),
          page: page,
        ));
      }
    }
    if (discoverSearchController.discoverSearchModel != null &&
        discoverSearchController.discoverSearchModel?.suggestedParties !=
            null) {
      discoverSearchController.discoverSearchModel?.suggestedParties ??= [];
      if (user.firstName!
          .startsWith(discoverSearchController.searchController.text)) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.discoverSearchModel?.suggestedParties
            ?.add(DiscoverPartyModel(
          details: GlobalVendorModel(
            id: page?.pageableId,
          ),
          page: page,
        ));
      }
    }
    discoverSearchController.update();
  }

  ///party unfollow effect discover see all parties
  ///
  static partyUnfollowEffectFromDiscoverSeeAll(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedPartiesListing != null &&
        discoverSearchController.suggestedPartiesListing != null) {
      discoverSearchController.suggestedPartiesListing ??= [];
      if (discoverSearchController.suggestedPartiesListing!.length <
          discoverSearchController.suggestedPartiesPagination.currentPage! *
              10) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.suggestedPartiesListing!
            .add(DiscoverPartyModel(
          details: GlobalVendorModel(id: page?.pageableId),
          page: page,
        ));
      }
      discoverSearchController.update();
    }
  }

  ///check for unfollow effect in news feed if user
  ///unfollow a party which exits in user's newsfeed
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

  ///party follow effect on discover search
  ///
  static partyFollowEffectOnDiscoverSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedParties
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    discoverSearchController.update();
  }

  ///party follow effect on discover search
  ///
  static partyFollowEffectOnGeneralSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedParties
        ?.map((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = true;
        element.page?.user?.followersCount =
            (element.page?.user?.followersCount ?? 0) + 1;
      }
    });
    partyFollowEffectOnDiscoverMain(user);
    discoverSearchController.update();
  }

  ///party follow effect on discover main model
  ///
  static partyFollowEffectOnDiscoverMain(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverMainModel?.suggestedParties
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    if (discoverSearchController.discoverMainModel!.suggestedParties!.length <
        10) {
      discoverSearchController.getDiscoverMainData(isGeneralSearch: false);
    }
    discoverSearchController.update();
  }

  ///party follow effect on discover see all parties model
  ///
  static partyFollowEffectOnDiscoverSeeAll(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.suggestedPartiesListing
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    if (discoverSearchController.suggestedPartiesListing != null &&
        discoverSearchController.suggestedPartiesListing!.isNotEmpty) {
      if (discoverSearchController.suggestedPartiesListing!.length < 10) {
        discoverSearchController.getSuggestedSeeAllListing(
            updatePage: false,
            pageType: PageTypeEnums.Political_Party.name.replaceAll("_", " "));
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
  ///follow a party which exits in user's newsfeed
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

  ///follow effect on parties details
  ///
  static followEffectOnPartyProfileDetails(UserGlobal user) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.partyDetail?.page?.user?.isFollowed = true;
      partyController.partyDetail?.page?.user?.followersCount =
          (partyController.partyDetail?.page?.user?.followersCount ?? 0) + 1;
      partyController.update();
    }
  }
}
