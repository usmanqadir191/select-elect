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

class OrganizationFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnOrganizations(
      FollowablePlaces followablePlace, UserGlobal user,
      {bool? isUnfollow = false}) {
    if (isUnfollow!) {
      if (followablePlace == FollowablePlaces.generalSearch) {
        organizationUnfollowEffectOnGeneralSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverSeeAll ||
          followablePlace == FollowablePlaces.discoverMain ||
          followablePlace == FollowablePlaces.discoverSearch) {
        organizationUnfollowEffectFromDiscoverSeeAll(user);
        organizationUnfollowEffectOnDiscover(user);
      } else if (followablePlace == FollowablePlaces.politicianDetail) {
        organizationUnfollowEffectOnDiscover(user);
        organizationUnfollowEffectOnGeneralSearch(user);
        organizationUnfollowEffectFromDiscoverSeeAll(user);
        unfollowEffectOnNewsFeed(user);
        unfollowEffectOnOrganizationProfileDetails(user);
      }
    } else {
      if (followablePlace == FollowablePlaces.generalSearch) {
        organizationFollowEffectOnGeneralSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverSearch) {
        partyFollowEffectOnDiscoverSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverMain) {
        organizationFollowEffectOnDiscoverMain(user);
      } else if (followablePlace == FollowablePlaces.discoverSeeAll) {
        organizationFollowEffectOnDiscoverSeeAll(user);
        organizationFollowEffectOnDiscoverMain(user);
      } else {
        organizationFollowEffectOnGeneralSearch(user);
        organizationFollowEffectOnDiscoverMain(user);
        organizationFollowEffectOnDiscoverSeeAll(user);
        followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        followEffectOnNewsFeed(user.id!);
      }
    }
  }

  ///functions to reflect organization's unfollow action
  ///

  ///organizations unfollow effect from general search
  ///
  static organizationUnfollowEffectOnGeneralSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedOrganizations
        ?.map((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = false;
        element.page?.user?.followersCount =
            (element.page?.user?.followersCount ?? 0) - 1;
      }
    });
  }

  ///unfollow effect on organization details
  ///
  static unfollowEffectOnOrganizationProfileDetails(UserGlobal user) {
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
  static organizationUnfollowEffectOnDiscover(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedOrganizations !=
            null) {
      discoverSearchController.discoverMainModel?.suggestedOrganizations ??= [];
      if (discoverSearchController
              .discoverMainModel!.suggestedOrganizations!.length <
          10) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.discoverMainModel?.suggestedOrganizations
            ?.add(DiscoverPartyModel(
          details: GlobalVendorModel(id: page?.pageableId),
          page: page,
        ));
      }
    }
    if (discoverSearchController.discoverSearchModel != null &&
        discoverSearchController.discoverSearchModel?.suggestedOrganizations !=
            null) {
      discoverSearchController.discoverSearchModel?.suggestedOrganizations ??=
          [];
      if (user.firstName!
          .startsWith(discoverSearchController.searchController.text)) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.discoverSearchModel?.suggestedOrganizations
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

  ///organization unfollow effect discover see all parties
  ///
  static organizationUnfollowEffectFromDiscoverSeeAll(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedOrganizationsListing != null &&
        discoverSearchController.suggestedOrganizationsListing != null) {
      discoverSearchController.suggestedOrganizationsListing ??= [];
      if (discoverSearchController.suggestedOrganizationsListing!.length <
          discoverSearchController
                  .suggestedOrganizationsPagination.currentPage! *
              10) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.suggestedOrganizationsListing!
            .add(DiscoverPartyModel(
          details: GlobalVendorModel(id: page?.pageableId),
          page: page,
        ));
      }
      discoverSearchController.update();
    }
  }

  ///check for unfollow effect in news feed if user
  ///unfollow an organization which exits in user's newsfeed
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

  ///organization follow effect on discover search
  ///
  static partyFollowEffectOnDiscoverSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedOrganizations
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    discoverSearchController.update();
  }

  ///organization follow effect on discover search
  ///
  static organizationFollowEffectOnGeneralSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedOrganizations
        ?.map((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = true;
        element.page?.user?.followersCount =
            (element.page?.user?.followersCount ?? 0) + 1;
      }
    });
    organizationFollowEffectOnDiscoverMain(user);
    discoverSearchController.update();
  }

  ///organization follow effect on discover main model
  ///
  static organizationFollowEffectOnDiscoverMain(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverMainModel?.suggestedOrganizations
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    if (discoverSearchController
            .discoverMainModel!.suggestedOrganizations!.length <
        10) {
      discoverSearchController.getDiscoverMainData(isGeneralSearch: false);
    }
    discoverSearchController.update();
  }

  ///organization follow effect on discover see all organizations model
  ///
  static organizationFollowEffectOnDiscoverSeeAll(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.suggestedOrganizationsListing
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    if (discoverSearchController.suggestedOrganizationsListing != null &&
        discoverSearchController.suggestedOrganizationsListing!.isNotEmpty) {
      if (discoverSearchController.suggestedOrganizationsListing!.length < 10) {
        discoverSearchController.getSuggestedSeeAllListing(
            updatePage: false, pageType: PageTypeEnums.Organization.name);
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
  ///follow a organization which exits in user's newsfeed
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

  ///follow effect on organizations details
  ///
  static followEffectOnOrganizationProfileDetails(UserGlobal user) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.partyDetail?.page?.user?.isFollowed = true;
      partyController.partyDetail?.page?.user?.followersCount =
          (partyController.partyDetail?.page?.user?.followersCount ?? 0) + 1;
      partyController.update();
    }
  }
}
