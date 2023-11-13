import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/discover/discover_party_model.dart';
import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/statisticsReflectionFunctions/user_follow_unfollow_functions.dart';

class BusinessFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnBusiness(
      FollowablePlaces followablePlace, UserGlobal user,
      {bool? isUnfollow = false}) {
    if (isUnfollow!) {
      if (followablePlace == FollowablePlaces.generalSearch) {
        businessUnfollowEffectOnGeneralSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverSeeAll ||
          followablePlace == FollowablePlaces.discoverMain ||
          followablePlace == FollowablePlaces.discoverSearch) {
        businessUnfollowEffectFromDiscoverSeeAll(user);
        businessUnfollowEffectOnDiscover(user);
      } else if (followablePlace == FollowablePlaces.politicianDetail) {
        businessUnfollowEffectOnDiscover(user);
        businessUnfollowEffectOnGeneralSearch(user);
        businessUnfollowEffectFromDiscoverSeeAll(user);
        unfollowEffectOnNewsFeed(user);
      }
      followUnFollowEffectOnUSerFollowingsList(user, isUnfollow: true);
      UserFollowUnfollowReflectionFunctions
          .followUnFollowEffectOnUSerFollowingsList(user, isUnfollow: true);
    } else {
      if (followablePlace == FollowablePlaces.generalSearch) {
        businessFollowEffectOnGeneralSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverSearch) {
        businessFollowEffectOnDiscoverSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverMain) {
        businessFollowEffectOnDiscoverMain(user);
      } else if (followablePlace == FollowablePlaces.discoverSeeAll) {
        businessFollowEffectOnDiscoverSeeAll(user);
        businessFollowEffectOnDiscoverMain(user);
      } else {
        businessFollowEffectOnGeneralSearch(user);
        businessFollowEffectOnDiscoverMain(user);
        businessFollowEffectOnDiscoverSeeAll(user);
        followEffectOnNewsFeed(user.id!);
      }
      unfollowEffectOnFollowedBusiness(user);
      followUnFollowEffectOnUSerFollowingsList(user, isUnfollow: false);
      UserFollowUnfollowReflectionFunctions
          .followUnFollowEffectOnUSerFollowingsList(user);
    }
  }

  ///functions to reflect business's unfollow action
  ///

  ///business unfollow effect from general search
  ///
  static businessUnfollowEffectOnGeneralSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedVendors
        ?.map((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = false;
        element.page?.user?.followersCount =
            (element.page?.user?.followersCount ?? 0) - 1;
      }
    });
  }

  ///unfollow effect on business details
  ///
  static unfollowEffectOnBusinessProfileDetails(UserGlobal user) {
    if (Get.isRegistered<PartyController>()) {
      VendorController vendorController = Get.find<VendorController>();
      vendorController.vendorOrBusinessDetail?.page?.user?.isFollowed = false;
      vendorController.vendorOrBusinessDetail?.page?.user?.followersCount =
          (vendorController
                      .vendorOrBusinessDetail?.page?.user?.followersCount ??
                  0) -
              1;
      vendorController.update();
    }
  }

  ///unfollow effect on discover main, and discover search screen
  ///
  static businessUnfollowEffectOnDiscover(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedVendors != null) {
      discoverSearchController.discoverMainModel?.suggestedVendors ??= [];
      if (discoverSearchController.discoverMainModel!.suggestedVendors!.length <
          10) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.discoverMainModel?.suggestedVendors
            ?.add(DiscoverPartyModel(
          details: GlobalVendorModel(id: page?.pageableId),
          page: page,
        ));
      }
    }
    if (discoverSearchController.discoverSearchModel != null &&
        discoverSearchController.discoverSearchModel?.suggestedVendors !=
            null) {
      discoverSearchController.discoverSearchModel?.suggestedVendors ??= [];
      if (user.firstName!
          .startsWith(discoverSearchController.searchController.text)) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.discoverSearchModel?.suggestedVendors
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

  ///business unfollow effect discover see all parties
  ///
  static businessUnfollowEffectFromDiscoverSeeAll(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedVendorsListing != null &&
        discoverSearchController.suggestedVendorsListing != null) {
      discoverSearchController.suggestedVendorsListing ??= [];
      if (discoverSearchController.suggestedVendorsListing!.length <
          discoverSearchController.suggestedVendorsPagination.currentPage! *
              10) {
        Page? page = user.page;
        page?.user = user;
        discoverSearchController.suggestedVendorsListing!
            .add(DiscoverPartyModel(
          details: GlobalVendorModel(id: page?.pageableId),
          page: page,
        ));
      }
      discoverSearchController.update();
    }
  }

  ///check for unfollow effect in news feed if user
  ///unfollow an business which exits in user's newsfeed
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

  ///check for unfollow effect on followed businesses if user
  ///unfollow an business which exits in followed businesses
  static unfollowEffectOnFollowedBusiness(UserGlobal user) {
    if (Get.isRegistered<VendorController>()) {
      VendorController vendorController = Get.find<VendorController>();
      vendorController.followingVendors
          ?.removeWhere((element) => element.id == user.id);
      vendorController.update();
    }
  }

  ///user follow effect functions
  ///

  ///business follow effect on discover search
  ///
  static businessFollowEffectOnDiscoverSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedVendors
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    discoverSearchController.update();
  }

  ///business follow effect on discover search
  ///
  static businessFollowEffectOnGeneralSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedVendors
        ?.map((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = true;
        element.page?.user?.followersCount =
            (element.page?.user?.followersCount ?? 0) + 1;
      }
    });
    businessFollowEffectOnDiscoverMain(user);
    discoverSearchController.update();
  }

  ///business follow effect on discover main model
  ///
  static businessFollowEffectOnDiscoverMain(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverMainModel?.suggestedVendors
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    if (discoverSearchController.discoverMainModel!.suggestedVendors!.length <
        10) {
      discoverSearchController.getDiscoverMainData(isGeneralSearch: false);
    }
    discoverSearchController.update();
  }

  ///user follow effect on discover see all business model
  ///
  static businessFollowEffectOnDiscoverSeeAll(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.suggestedVendorsListing
        ?.removeWhere((element) => element.page?.user?.id == user.id);
    if (discoverSearchController.suggestedVendorsListing != null &&
        discoverSearchController.suggestedVendorsListing!.isNotEmpty) {
      if (discoverSearchController.suggestedVendorsListing!.length < 10) {
        discoverSearchController.getSuggestedSeeAllListing(
            updatePage: false, pageType: PageTypeEnums.Business.name);
      }
    }
    discoverSearchController.update();
  }

  ///followUnfollowEffectOnFollowingsListing
  ///
  static followUnFollowEffectOnUSerFollowingsList(UserGlobal user,
      {bool? isUnfollow = false}) {
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      log("in profile view followings counter setter");
      if (isUnfollow!) {
        Get.find<ProfileViewController>().userProfileDetailsList.map((element) {
          if (element.userGlobal?.id == user.id) {
            element.userGlobal?.followersCount =
                (element.userGlobal?.followersCount ?? 0) - 1;
          }
          Get.find<ProfileViewController>().update();
        });
        if (Get.isRegistered<StatesController>()) {
          Get.find<StatesController>().statisticsData.map((e) {
            e.followings?.removeWhere((element) => element.id == user.id);
          });
          Get.find<StatesController>().update();
        }
      } else {
        Get.find<ProfileViewController>().userProfileDetailsList.map((element) {
          if (element.userGlobal?.id == user.id) {
            element.userGlobal?.followersCount =
                (element.userGlobal?.followersCount ?? 0) + 1;
          }
          Get.find<ProfileViewController>().update();
        });
        if (Get.isRegistered<StatesController>()) {
          Get.find<StatesController>().statisticsData.map((e) {
            e.followings?.add(user);
          });
          Get.find<StatesController>().update();
        }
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
  ///follow a business which exits in user's newsfeed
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

  ///follow effect on business details
  ///
  static followEffectOnBusinessProfileDetails(UserGlobal user) {
    if (Get.isRegistered<PartyController>()) {
      VendorController vendorController = Get.find<VendorController>();
      vendorController.vendorOrBusinessDetail?.page?.user?.isFollowed = true;
      vendorController.vendorOrBusinessDetail?.page?.user?.followersCount =
          (vendorController
                      .vendorOrBusinessDetail?.page?.user?.followersCount ??
                  0) +
              1;
      vendorController.update();
    }
  }
}
