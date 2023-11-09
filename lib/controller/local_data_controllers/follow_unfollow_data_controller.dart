import 'dart:developer';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

class FollowUnFollowDataController extends GetxController
    implements GetxService {
  ///Follow on tap
  ///
  /// on tap function of follow button
  followOnTap(UserGlobal user, int followerId,
      {String? from = "Discover Main",
        FollowablePlaces followablePlace = FollowablePlaces.politicianDetail,
        PageTypeEnums type = PageTypeEnums.Politician,
        bool? isGeneralSearch = false}) async {
    GeneralResponseModel? generalResponseModel =
    await Get.find<CommonApiController>()
        .followRequest(user.id!, followerId);
    try {
      if (generalResponseModel?.status?.success == true) {

      }
    } catch (e) {
      log("exception in follow => ${e.toString()}");
    }
  }

  followEffect(FollowablePlaces followablePlace, int followId,
      PageTypeEnums pageType) {
    if (pageType == PageTypeEnums.Politician) {
      followUnFollowEffectForPolitician(
          followablePlace, followId, pageType, isUnfollow: false);
      update();
    } else if (pageType == PageTypeEnums.Political_Party) {
      followUnFollowEffectForPoliticalParty(
          followablePlace, followId, pageType, isUnfollow: false);
      update();
    } else if (pageType == PageTypeEnums.Organization) {
      followUnFollowEffectForOrganization(
          followablePlace, followId, pageType, isUnfollow: false);
      update();
    } else if (pageType == PageTypeEnums.) {
      followUnFollowEffectForVendor(
          followablePlace, followId, pageType, isUnfollow: false);
      update();
    } else if (followablePlace == FollowablePlaces.userDetails) {
      followUnFollowEffectForUsers(
          followablePlace, followId, PageTypeEnums pageType, isUnfollow: false);
      update();
    }
  }

  ///politicians followers count On tap
  ///
  politicianFollowersCountOnTap(Page page, {bool? isPrivate = false}) {
    Get
        .find<HomeController>()
        .tabController
        .animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updatePageStatesTotalCount(page);
    Get
        .find<StatesController>()
        .statisticsData
        .last
        .pageId = page.id!;
    Get
        .find<StatesController>()
        .statisticsData
        .last
        .userId = page.user!.id!;
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Volunteers.name);
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Endorsements.name);
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [isPrivate, page.displayName ?? ""],
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get
            .find<StatesController>()
            .statisticsData
            .isNotEmpty) {
          Get
              .find<StatesController>()
              .statisticsData
              .removeLast();
        }
      }
    });
  }

  ///party of organization's followers count On tap
  ///
  partyOrganizationFollowersCountOnTap(Page page, {isPrivate = false}) {
    Get
        .find<PartyController>()
        .tabController
        ?.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updatePageStatesTotalCount(page);
    Get
        .find<StatesController>()
        .statisticsData
        .last
        .pageId = page.id!;
    Get
        .find<StatesController>()
        .statisticsData
        .last
        .userId = page.user!.id!;
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name);
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Endorsements.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Volunteers.name);
    Get.toNamed(
      routeViewPartyStat,
      arguments: true,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get
            .find<StatesController>()
            .statisticsData
            .isNotEmpty) {
          Get
              .find<StatesController>()
              .statisticsData
              .removeLast();
        }
      }
    });
  }

  ///
  ///business(vendor) followers count On tap
  ///
  businessFollowersCountOnTap(Page page, {bool? isPrivate = false}) {
    Get
        .find<VendorController>()
        .tabController
        ?.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updatePageStatesTotalCount(page);
    Get
        .find<StatesController>()
        .statisticsData
        .last
        .pageId = page.id!;
    Get
        .find<StatesController>()
        .statisticsData
        .last
        .userId = page.user!.id!;
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Followers.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name);
    Get.toNamed(
      routeViewVendorStats,
      arguments: isPrivate,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get
            .find<StatesController>()
            .statisticsData
            .isNotEmpty) {
          Get
              .find<StatesController>()
              .statisticsData
              .removeLast();
        }
      }
    });
  }

  ///user followings count on tap
  ///
  userFollowingsCountOnTap(UserGlobal userGlobal) {
    Get
        .find<UserController>()
        .timelineInfoTabController
        .animateTo(1);
    Get.put(StatesController());
    Get.find<StatesController>().updateUserStatesTotalCount(userGlobal);
    Get
        .find<StatesController>()
        .statisticsData
        .last
        .userId = userGlobal.id!;
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Volunteered.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get
            .find<StatesController>()
            .statisticsData
            .isNotEmpty) {
          Get
              .find<StatesController>()
              .statisticsData
              .removeLast();
        }
      }
    });
  }

  ///user's followers count On tap
  ///
  userFollowersCountOnTap(UserGlobal userGlobal) {
    Get
        .find<UserController>()
        .timelineInfoTabController
        .animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updateUserStatesTotalCount(userGlobal);
    Get
        .find<StatesController>()
        .statisticsData
        .last
        .userId = userGlobal.id!;
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Volunteers.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get
            .find<StatesController>()
            .statisticsData
            .isNotEmpty) {
          Get
              .find<StatesController>()
              .statisticsData
              .removeLast();
        }
      }
    });
  }

  ///functions to reflect follow or on follow effect throughout the app
  ///
  followUnFollowEffectForPoliticalParty(FollowablePlaces followablePlace,
      int followId, PageTypeEnums pageType,
      {bool? isGeneralSearch = false, isUnfollow = false}) {
    try {
      if (isGeneralSearch!) {
        int? index = discoverSearchModel?.suggestedParties
            ?.indexWhere((element) => element.page?.user?.id == followId);
        if (index != null && index != -1) {
          if (isUnfollow!) {
            discoverSearchModel
                ?.suggestedParties?[index].page?.user?.isFollowed = false;
            discoverSearchModel!.suggestedParties![index].page?.user
                ?.followersCount = (discoverSearchModel!
                .suggestedParties![index].page?.user?.followersCount ??
                0) -
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
          } else {
            discoverSearchModel
                ?.suggestedParties?[index].page?.user?.isFollowed = true;
            discoverSearchModel!.suggestedParties![index].page?.user
                ?.followersCount = (discoverSearchModel!
                .suggestedParties![index].page?.user?.followersCount ??
                0) +
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
          }
          discoverMainModel?.suggestedParties?.removeWhere(
                  (element) => element.page?.user?.id == followId);
          suggestedPartiesListing?.removeWhere(
                  (element) => element.page?.user?.id == followId);
        }
      } else {
        discoverMainModel?.suggestedParties
            ?.removeWhere((element) => element.page?.user?.id == followId);

        discoverSearchModel?.suggestedParties
            ?.removeWhere((element) => element.page?.user?.id == followId);

        suggestedPartiesListing
            ?.removeWhere((element) => element.page?.user?.id == followId);
        getDiscoverMainData();
        getDiscoverMainData(searchText: searchController.text);
        getSuggestedSeeAllListing(
            pageType: PageTypeEnums.Political_Party.name.replaceAll("_", " "));

        followUnFollowEffectOnUSerFollowingsList(
            isUnfollow: isUnfollow! ? true : false);
      }
      if ((discoverMainModel?.suggestedParties?.length ?? 0) < 10) {
        getDiscoverMainData();
      }
      if ((suggestedPartiesListing?.length ?? 0) < 10) {
        getSuggestedSeeAllListing(
            pageType: PageTypeEnums.Political_Party.name.replaceAll("_", " "));
      }
    } catch (e) {
      log("exception in follow/unfollow effect for political party");
      update();
    }
    update();
  }

  followUnFollowEffectForPolitician(FollowablePlaces followablePlace,
      int followId, PageTypeEnums pageType,
      {isUnfollow = false}) {
    try {
      if (isUnfollow!) {
        if (followablePlace == FollowablePlaces.generalSearch ||
            followablePlace == FollowablePlaces.discoverMain ||
            followablePlace == FollowablePlaces.discoverSeeAll) {}
      } else {

      }
      if (isGeneralSearch!) {
        int? index = discoverSearchModel?.suggestedPoliticians
            ?.indexWhere((element) => element.page?.user?.id == followId);
        if (index != null && index != -1) {
          if (isUnfollow!) {
            discoverSearchModel
                ?.suggestedPoliticians?[index].page?.user?.isFollowed = false;
            discoverSearchModel!.suggestedPoliticians![index].page?.user
                ?.followersCount = (discoverSearchModel!
                .suggestedPoliticians![index]
                .page
                ?.user
                ?.followersCount ??
                0) -
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
          } else {
            discoverSearchModel
                ?.suggestedPoliticians?[index].page?.user?.isFollowed = true;
            discoverSearchModel!.suggestedPoliticians![index].page?.user
                ?.followersCount = (discoverSearchModel!
                .suggestedPoliticians![index]
                .page
                ?.user
                ?.followersCount ??
                0) +
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
          }
          discoverMainModel?.suggestedPoliticians?.removeWhere(
                  (element) => element.page?.user?.id == followId);
          suggestedPoliticiansListing?.removeWhere(
                  (element) => element.page?.user?.id == followId);
        }
      } else {
        if (isUnfollow == false) {
          discoverMainModel?.suggestedPoliticians?.removeWhere(
                  (element) => element.page?.user?.id == followId);
          discoverSearchModel?.suggestedPoliticians?.removeWhere(
                  (element) => element.page?.user?.id == followId);
          suggestedPoliticiansListing?.removeWhere(
                  (element) => element.page?.user?.id == followId);
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        } else {
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
        }
      }
      if (isUnfollow == false) {
        if ((discoverMainModel?.suggestedPoliticians?.length ?? 0) < 10) {
          getDiscoverMainData();
        }
        if ((suggestedPoliticiansListing?.length ?? 0) < 10) {
          getSuggestedSeeAllListing(pageType: PageTypeEnums.Politician.name);
        }
      }
    } catch (e) {
      log("exception in follow/unfollow effect for politician");
      update();
    }
    update();
  }


  ///follow effect on politicians search results
  ///
  followEffectOnPoliticiansSearchResults(int followId,
      FollowablePlaces followablePlace) {
    if (followablePlace == FollowablePlaces.generalSearch) {
      DiscoverSearchController discoverSearchController = Get.find<
          DiscoverSearchController>();
      discoverSearchController.discoverSearchModel?.suggestedPoliticians
          ?.every((element) {
        if (element.page?.user?.id == followId) {
          element.page?.user?.isFollowed = true;
          element.page?.user?.followersCount = (element.page?.user
              ?.followersCount ?? 0) + 1;
        }
        discoverSearchController.update();
        return true;
      });
    } else {
      DiscoverSearchController discoverSearchController = Get.find<
          DiscoverSearchController>();
      discoverSearchController.discoverSearchModel?.suggestedPoliticians
          ?.removeWhere((element) => element.page?.user?.id == followId);
      discoverSearchController.update();
      return true;
    }
  }


  ///follow effect on politicians discover main results
  ///
  followEffectOnPoliticiansDiscoverMainResults(int followId,
      FollowablePlaces followablePlace) {
    DiscoverSearchController discoverSearchController = Get.find<
        DiscoverSearchController>();
    discoverSearchController.discoverMainModel?.suggestedPoliticians
        ?.removeWhere((element) => element.page?.user?.id == followId);
    discoverSearchController.update();
  }

  ///follow effect on politicians see all results
  ///
  followEffectOnPoliticianDiscoverSeeAllResults(int followId,
      FollowablePlaces followablePlace) {
    DiscoverSearchController discoverSearchController = Get.find<
        DiscoverSearchController>();
    discoverSearchController.suggestedPoliticiansListing
        ?.removeWhere((element) => element.page?.user?.id == followId);
    discoverSearchController.update(
    );
  }


  followUnFollowEffectForOrganization(int followableId,
      {bool? isGeneralSearch = false, isUnfollow = false}) {
    try {
      if (isGeneralSearch!) {
        int? index = discoverSearchModel?.suggestedOrganizations
            ?.indexWhere((element) => element.page?.user?.id == followableId);
        log("index => ${index}");
        if (index != null && index != -1) {
          if (isUnfollow!) {
            discoverSearchModel
                ?.suggestedOrganizations?[index].page?.user?.isFollowed = false;
            discoverSearchModel!.suggestedOrganizations![index].page?.user
                ?.followersCount = discoverSearchModel!
                .suggestedOrganizations![index]
                .page!
                .user!
                .followersCount! -
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
          } else {
            discoverSearchModel
                ?.suggestedOrganizations?[index].page?.user?.isFollowed = true;
            discoverSearchModel!.suggestedOrganizations![index].page?.user
                ?.followersCount = (discoverSearchModel!
                .suggestedOrganizations![index]
                .page
                ?.user
                ?.followersCount ??
                0) +
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
          }
          discoverMainModel?.suggestedOrganizations?.removeWhere(
                  (element) => element.page?.user?.id == followableId);
          suggestedOrganizationsListing?.removeWhere(
                  (element) => element.page?.user?.id == followableId);
        }
      } else {
        if (isUnfollow == false) {
          discoverMainModel?.suggestedOrganizations?.removeWhere(
                  (element) => element.page?.user?.id == followableId);
          discoverSearchModel?.suggestedOrganizations?.removeWhere(
                  (element) => element.page?.user?.id == followableId);
          suggestedOrganizationsListing?.removeWhere(
                  (element) => element.page?.user?.id == followableId);
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        } else {
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
        }
      }
      if (isUnfollow == false) {
        if ((discoverMainModel?.suggestedOrganizations?.length ?? 0) < 10) {
          getDiscoverMainData();
        }
        if ((suggestedOrganizationsListing?.length ?? 0) < 10) {
          getSuggestedSeeAllListing(pageType: PageTypeEnums.Organization.name);
        }
      } else {}
    } catch (e) {
      log("exception in follow/unfollow effect for organizations");
      update();
    }
    update();
  }

  followUnFollowEffectForVendor(int followableId,
      {bool? isGeneralSearch = false, isUnfollow = false}) {
    log("in vendor effect");
    try {
      if (isGeneralSearch!) {
        int? index = discoverSearchModel?.suggestedVendors
            ?.indexWhere((element) => element.page?.user?.id == followableId);
        if (index != null && index != -1) {
          if (isUnfollow!) {
            discoverSearchModel
                ?.suggestedVendors?[index].page?.user?.isFollowed = false;
            discoverSearchModel!.suggestedVendors![index].page?.user
                ?.followersCount = (discoverSearchModel!
                .suggestedVendors![index].page?.user?.followersCount ??
                0) -
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
          } else {
            discoverSearchModel
                ?.suggestedVendors?[index].page?.user?.isFollowed = true;
            discoverSearchModel!.suggestedVendors![index].page?.user
                ?.followersCount = (discoverSearchModel!
                .suggestedVendors![index].page?.user?.followersCount ??
                0) +
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
          }
          discoverMainModel?.suggestedVendors?.removeWhere(
                  (element) => element.page?.user?.id == followableId);
          suggestedVendorsListing?.removeWhere(
                  (element) => element.page?.user?.id == followableId);
        }
      } else {
        if (isUnfollow == false) {
          discoverMainModel?.suggestedVendors?.removeWhere(
                  (element) => element.page?.user?.id == followableId);
          discoverSearchModel?.suggestedVendors?.removeWhere(
                  (element) => element.page?.user?.id == followableId);
          suggestedVendorsListing?.removeWhere(
                  (element) => element.page?.user?.id == followableId);
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        } else {
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
        }
      }
      if (isUnfollow == false) {
        if ((discoverMainModel?.suggestedVendors?.length ?? 0) < 10) {
          getDiscoverMainData();
        }
        if ((suggestedVendorsListing?.length ?? 0) < 10) {
          getSuggestedSeeAllListing(pageType: PageTypeEnums.Vendor.name);
        }
      }
    } catch (e) {
      log("exception in follow/unfollow effect for vendor");
      update();
    }
    update();
  }

  followUnFollowEffectForUsers(int followableId,
      {bool? isGeneralSearch = false, isUnfollow = false}) {
    try {
      if (isGeneralSearch!) {
        int? index = discoverSearchModel?.suggestedUsers
            ?.indexWhere((element) => element.id == followableId);
        if (index != null && index != -1) {
          if (isUnfollow!) {
            discoverSearchModel?.suggestedUsers?[index].isFollowed = false;
            discoverSearchModel!.suggestedUsers![index].followersCount =
                discoverSearchModel!.suggestedUsers![index].followersCount! - 1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
          } else {
            discoverSearchModel?.suggestedUsers?[index].isFollowed = true;
            discoverSearchModel!.suggestedUsers![index].followersCount =
                discoverSearchModel!.suggestedUsers![index].followersCount! + 1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
          }
          discoverMainModel?.suggestedUsers
              ?.removeWhere((element) => element.id == followableId);
          suggestedUsersListing
              ?.removeWhere((element) => element.id == followableId);
        }
      } else {
        if (isUnfollow == false) {
          discoverMainModel?.suggestedUsers
              ?.removeWhere((element) => element.id == followableId);
          discoverSearchModel?.suggestedUsers
              ?.removeWhere((element) => element.id == followableId);
          suggestedUsersListing
              ?.removeWhere((element) => element.id == followableId);
          getDiscoverMainData();
          getDiscoverMainData(searchText: searchController.text);
          getSuggestedSeeAllListing(pageType: PageTypeEnums.User.name);
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        } else {
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
        }
      }
      if (isUnfollow == false) {
        if ((discoverMainModel?.suggestedUsers?.length ?? 0) < 10) {
          getDiscoverMainData();
        }
        if ((suggestedUsersListing?.length ?? 0) < 10) {
          getSuggestedSeeAllListing(pageType: PageTypeEnums.User.name);
        }
      }
    } catch (e) {
      log("exception in follow/unfollow effect for users");
      update();
    }
    update();
  }

  ///followUnfollowEffectOnFollowingsListing
  ///
  followUnFollowEffectOnUSerFollowingsList({bool? isUnfollow = false}) {
    if (Get.isRegistered<ProfileViewController>() &&
        Get
            .find<ProfileViewController>()
            .userProfileDetailsList
            .isNotEmpty) {
      log("in profile view followings counter setter");
      if (isUnfollow!) {
        Get
            .find<ProfileViewController>()
            .userProfileDetailsList
            .last
            .userGlobal
            ?.followingsCount = (Get
            .find<ProfileViewController>()
            .userProfileDetailsList
            .last
            .userGlobal!
            .followingsCount ??
            0) -
            1;
      } else {
        Get
            .find<ProfileViewController>()
            .userProfileDetailsList
            .last
            .userGlobal
            ?.followingsCount = (Get
            .find<ProfileViewController>()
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
        Get
            .find<StatesController>()
            .statisticsData
            .last
            .followingsCount =
            Get
                .find<StatesController>()
                .statisticsData
                .last
                .followingsCount! -
                1;
      } else {
        Get
            .find<StatesController>()
            .statisticsData
            .last
            .followingsCount =
            Get
                .find<StatesController>()
                .statisticsData
                .last
                .followingsCount! +
                1;
      }
      Get.find<StatesController>().update();
    }
  }


  ///check for follow effect in news feed if user
  ///follow a user which exits in user's newsfeed
  followEffectOnNewsFeed(int followId) {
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

  ///check for unfollow effect in news feed if user
  ///unfollow a user which exits in user's newsfeed
  unfollowEffectOnNewsFeed(int followId) {
    HomeController homeController = Get.find<HomeController>();
    homeController.newsFeedListing?.every((element) {
      if (element.user?.id == followId) {
        element.user?.isFollowed = false;
        element.user?.followersCount = (element.user?.followersCount ?? 0) - 1;
      }
      homeController.update();
      return true;
    });
  }


  ///follow effect on current user's states
  ///
  followEffectOnCurrentUserProfileAndStates(UserGlobal user) {
    Get
        .find<UserController>()
        .userModel
        .value
        .followersCount = Get
        .find<UserController>()
        .userModel
        .value
        .followersCount! + 1;
    if (Get.isRegistered<ProfileViewController>()) {
      ProfileViewController profileViewController = Get.find<
          ProfileViewController>();
      profileViewController.userProfileDetailsList.map((userProfile) {
        if (userProfile.userGlobal?.id == user.id) {
          userProfile.userGlobal?.isFollowed = true;
          userProfile.userGlobal?.followersCount =
              (userProfile.userGlobal?.followersCount ?? 0) + 1;
        }
        profileViewController.update();
      });
    }
  }


  ///unfollow effect on current user's states
  ///
  unfollowEffectOnCurrentUserProfileAndStates(UserGlobal user) {
    Get
        .find<UserController>()
        .userModel
        .value
        .followersCount = Get
        .find<UserController>()
        .userModel
        .value
        .followersCount! - 1;
    if (Get.isRegistered<ProfileViewController>()) {
      ProfileViewController profileViewController = Get.find<
          ProfileViewController>();
      profileViewController.userProfileDetailsList.map((userProfile) {
        if (userProfile.userGlobal?.id == user.id) {
          userProfile.userGlobal?.isFollowed = false;
          userProfile.userGlobal?.followersCount =
              (userProfile.userGlobal?.followersCount ?? 0) - 1;
        }
        profileViewController.update();
      });
    }
  }
}
