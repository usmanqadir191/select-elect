import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/discover/discover_party_model.dart';
import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/statisticsReflectionFunctions/user_follow_unfollow_functions.dart';

class PartyFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnParties(
      FollowablePlaces followablePlace, UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    if (isUnfollow!) {
      partyUnfollowEffectOnGeneralSearch(user, response);
      partyUnfollowEffectFromDiscoverSeeAll(user, response);
      partyUnfollowEffectOnDiscover(user, response);
      unfollowEffectOnNewsFeed(user, response);
      UserFollowUnfollowReflectionFunctions
          .followUnFollowEffectOnUSerFollowingsList(user, response,
              isUnfollow: true);
      unfollowEffectOnFollowedParties(user);
      unfollowEffectOnPartyProfileDetails(user, response);
    } else {
      if (followablePlace == FollowablePlaces.generalSearch ||
          Get.find<DiscoverSearchController>().isGeneralSearch.isTrue) {
        partyFollowEffectOnGeneralSearch(user, response);
      } else {
        partyFollowEffectOnDiscoverSearch(user);
      }
      partyFollowEffectOnDiscoverSeeAll(user);
      partyFollowEffectOnDiscoverMain(user);
      UserFollowUnfollowReflectionFunctions
          .followUnFollowEffectOnUSerFollowingsList(user, response);
      followEffectOnNewsFeed(user.id!, response);
      followEffectOnFollowedParties(user);
      followEffectOnPartyProfileDetails(user, response);
    }
  }

  ///functions to reflect party's unfollow action
  ///

  ///party unfollow effect from general search
  ///
  static partyUnfollowEffectOnGeneralSearch(
      UserGlobal user, UserGlobal response) {
    log("unfollow general search");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedParties
        ?.every((element) {
      log("un follow in general search every");
      if (element.page?.user?.id == user.id) {
        element.page?.user = response;
      }
      discoverSearchController.update();
      return true;
    });
  }

  ///unfollow effect on party details
  ///
  static unfollowEffectOnPartyProfileDetails(
      UserGlobal user, UserGlobal response) {
    log("unfollow profile details");
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.partyDetail?.page?.user = response;
      partyController.update();
    }
  }

  ///unfollow effect on discover main, and discover search screen
  ///
  static partyUnfollowEffectOnDiscover(UserGlobal user, UserGlobal response) {
    log("unfollow on discover");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedParties != null) {
      discoverSearchController.discoverMainModel?.suggestedParties ??= [];
      if (discoverSearchController.discoverMainModel!.suggestedParties!.length <
          10) {
        Page? page = user.page;
        page?.user = response;
        discoverSearchController.discoverMainModel?.suggestedParties
            ?.add(DiscoverPartyModel(
          details: GlobalVendorModel(id: page?.pageableId),
          page: page,
        ));
      }
    }
    discoverSearchController.update();
  }

  ///check for unfollow effect on followed parties if user
  ///unfollow an party which exits in followed parties
  static unfollowEffectOnFollowedParties(UserGlobal user) {
    log("unfollow on followed parties");
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.followingParties
          ?.removeWhere((element) => element.id == user.id);
      partyController.update();
    }
  }

  ///party unfollow effect discover see all parties
  ///
  static partyUnfollowEffectFromDiscoverSeeAll(
      UserGlobal user, UserGlobal response) {
    log("unfollow on discover see all");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedPartiesListing != null &&
        discoverSearchController.suggestedPartiesListing != null) {
      discoverSearchController.suggestedPartiesListing ??= [];
      if (discoverSearchController.suggestedPartiesListing!.length <
          discoverSearchController.suggestedPartiesPagination.currentPage! *
              10) {
        Page? page = user.page;
        page?.user = response;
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
  static unfollowEffectOnNewsFeed(UserGlobal user, UserGlobal response) {
    log("unfollow on news feed");
    HomeController homeController = Get.find<HomeController>();
    homeController.newsFeedListing?.every((element) {
      if (element.user?.id == user.id) {
        element.user = response;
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
    log("follow on discover search");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedParties
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    discoverSearchController.update();
  }

  ///party follow effect on discover search
  ///
  static partyFollowEffectOnGeneralSearch(
      UserGlobal user, UserGlobal response) {
    log("follow on general search");
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedParties
        ?.every((element) {
      log("in general search every");
      if (element.page?.user?.id == user.id) {
        element.page?.user = response;
      }
      return true;
    });
    discoverSearchController.update();
  }

  ///party follow effect on discover main model
  ///
  static partyFollowEffectOnDiscoverMain(UserGlobal user) {
    log("follow on discover main");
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
    log("follow on discover see all");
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

  ///check for follow effect in news feed if user
  ///follow a party which exits in user's newsfeed
  static followEffectOnNewsFeed(int followId, UserGlobal response) {
    log("follow effect on news feed");
    HomeController homeController = Get.find<HomeController>();
    homeController.newsFeedListing?.every((element) {
      if (element.user?.id == followId) {
        element.user = response;
      }
      homeController.update();
      return true;
    });
  }

  ///check for follow effect on followed parties if user
  ///follow an party which exits in followed parties
  static followEffectOnFollowedParties(UserGlobal user) {
    if (Get.isRegistered<PartyController>()) {
      log("follow effect on followed parties");
      PartyController partyController = Get.find<PartyController>();
      partyController.followingParties ??= [];
      partyController.followingParties?.add(user);
      partyController.update();
    }
  }

  ///follow effect on parties details
  ///
  static followEffectOnPartyProfileDetails(
      UserGlobal user, UserGlobal response) {
    log("follow effect on party profile details");
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.partyDetail?.page?.user = response;
      partyController.update();
    }
  }
}
