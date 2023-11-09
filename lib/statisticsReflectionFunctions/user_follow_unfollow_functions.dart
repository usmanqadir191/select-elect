import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/post_statistics_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';

class UserFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnUsers(
      FollowablePlaces followablePlace, UserGlobal user,
      {bool? isUnfollow = false}) {
    if (isUnfollow!) {
      if (followablePlace == FollowablePlaces.generalSearch) {
        userUnfollowEffectOnGeneralSearch(user);
      } else if (followablePlace == FollowablePlaces.postCommentsLikesListing) {
        unfollowEffectOnUserProfileDetails(user);
        unfollowEffectOnNewsFeed(user);
        reflectUnfollowFromCommentsLikesListing(user);
        userUnfollowEffectOnDiscover(user);
        userUnfollowEffectFromDiscoverSeeAll(user);
      } else if (followablePlace == FollowablePlaces.userDetails) {
        unfollowEffectOnUserProfileDetails(user);
        unfollowEffectOnNewsFeed(user);
        reflectUnfollowFromCommentsLikesListing(user);
        userUnfollowEffectOnDiscover(user);
        userUnfollowEffectFromDiscoverSeeAll(user);
      }
    } else {
      if (followablePlace == FollowablePlaces.generalSearch) {
        userFollowEffectOnGeneralSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverSearch) {
        userFollowEffectOnDiscoverSearch(user);
      } else if (followablePlace == FollowablePlaces.discoverMain) {
        userFollowEffectOnDiscoverMain(user);
      } else if (followablePlace == FollowablePlaces.discoverSeeAll) {
        userFollowEffectOnDiscoverSeeAll(user);
        userFollowEffectOnDiscoverMain(user);
      } else if (followablePlace == FollowablePlaces.postCommentsLikesListing) {
        reflectFollowFromPostCommentsLikesListing(user);
      } else if (followablePlace == FollowablePlaces.postSharesListing) {
        reflectFollowFromPostSharersListing(user);
      } else {
        userFollowEffectOnGeneralSearch(user);
        userFollowEffectOnDiscoverMain(user);
        userFollowEffectOnDiscoverSearch(user);
        userFollowEffectOnDiscoverSeeAll(user);
        followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        reflectFollowFromPostCommentsLikesListing(user);
        reflectFollowFromPostSharersListing(user);
        followEffectOnNewsFeed(user.id!);
      }
    }
  }

  ///functions to reflect user's unfollow action
  ///

  ///user unfollow effect from general search
  ///
  static userUnfollowEffectOnGeneralSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedUsers
        ?.map((element) {
      if (element.id == user.id) {
        element.isFollowed = false;
        element.followersCount = (element.followersCount ?? 0) - 1;
      }
    });
  }

  ///unfollow effect on user's details screen
  ///
  static unfollowEffectOnUserProfileDetails(UserGlobal user) {
    Get.find<UserController>().userModel.value.followingsCount =
        Get.find<UserController>().userModel.value.followingsCount! - 1;
    if (Get.isRegistered<ProfileViewController>()) {
      ProfileViewController profileViewController =
          Get.find<ProfileViewController>();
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

  ///unfollow effect on discover main, and discover search screen
  ///
  static userUnfollowEffectOnDiscover(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedUsers != null) {
      discoverSearchController.discoverMainModel?.suggestedUsers ??= [];
      if (discoverSearchController.discoverMainModel!.suggestedUsers!.length <
          10) {
        discoverSearchController.discoverMainModel?.suggestedUsers?.add(user);
      }
    }
    if (discoverSearchController.discoverSearchModel != null &&
        discoverSearchController.discoverSearchModel?.suggestedUsers != null) {
      discoverSearchController.discoverSearchModel?.suggestedUsers ??= [];
      if (user.firstName!
              .startsWith(discoverSearchController.searchController.text) ||
          user.lastName!
              .startsWith(discoverSearchController.searchController.text)) {
        discoverSearchController.discoverSearchModel?.suggestedUsers?.add(user);
      }
    }
    discoverSearchController.update();
  }

  ///user unfollow effect discover see all users
  ///
  static userUnfollowEffectFromDiscoverSeeAll(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedUsersListing != null &&
        discoverSearchController.suggestedUsersListing != null) {
      discoverSearchController.suggestedUsersListing ??= [];
      if (discoverSearchController.suggestedUsersListing!.length <
          discoverSearchController.suggestedUsersPagination.currentPage! * 10) {
        discoverSearchController.suggestedUsersListing!.add(user);
      }
      discoverSearchController.update();
    }
  }

  ///function to reflect unfollow effect from post or comments likes listing
  ///
  static reflectUnfollowFromCommentsLikesListing(UserGlobal user) {
    if (Get.isRegistered<PostStatisticsController>()) {
      PostStatisticsController postStatisticsController =
          Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.map((postStatisticsData) {
        postStatisticsData.likers?.map((postLiker) {
          if (postLiker.id == user.id) {
            postLiker.isFollowed = false;
            postLiker.followersCount = (postLiker.followersCount ?? 0) - 1;
          }
        });
      });
      postStatisticsController.update();
    }
  }

  ///function to reflect unfollow effect from post sharers listing
  ///
  static reflectUnfollowFromCommentsSharersListing(UserGlobal user) {
    if (Get.isRegistered<PostStatisticsController>()) {
      PostStatisticsController postStatisticsController =
          Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.map((postStatisticsData) {
        postStatisticsData.shares?.map((postSharer) {
          if (postSharer.id == user.id) {
            postSharer.isFollowed = false;
            postSharer.followersCount = (postSharer.followersCount ?? 0) - 1;
          }
        });
      });
      postStatisticsController.update();
    }
  }

  ///user follow effect functions
  ///

  ///user follow effect on discover search
  ///
  static userFollowEffectOnDiscoverSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedUsers
        ?.removeWhere((element) => element.id == user.id);
    discoverSearchController.update();
  }

  ///user follow effect on discover search
  ///
  static userFollowEffectOnGeneralSearch(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedUsers
        ?.map((element) {
      if (element.id == user.id) {
        element.isFollowed = true;
        element.followersCount = (element.followersCount ?? 0) + 1;
      }
    });
    userFollowEffectOnDiscoverMain(user);
    discoverSearchController.update();
  }

  ///user follow effect on discover main model
  ///
  static userFollowEffectOnDiscoverMain(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverMainModel?.suggestedUsers
        ?.removeWhere((element) => element.id == user.id);
    if (discoverSearchController.discoverMainModel!.suggestedUsers!.length <
        10) {
      discoverSearchController.getDiscoverMainData(isGeneralSearch: false);
    }
    discoverSearchController.update();
  }

  ///user follow effect on discover see all users model
  ///
  static userFollowEffectOnDiscoverSeeAll(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.suggestedUsersListing
        ?.removeWhere((element) => element.id == user.id);
    if (discoverSearchController.suggestedUsersListing != null &&
        discoverSearchController.suggestedUsersListing!.isNotEmpty) {
      if (discoverSearchController.suggestedUsersListing!.length < 10) {
        discoverSearchController.getSuggestedSeeAllListing(
            updatePage: false, pageType: PageTypeEnums.User.name);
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
  ///follow a user which exits in user's newsfeed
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

  ///check for unfollow effect in news feed if user
  ///unfollow a user which exits in user's newsfeed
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

  ///follow effect on current user's states
  ///
  static followEffectOnUserProfileDetails(UserGlobal user) {
    Get.find<UserController>().userModel.value.followingsCount =
        Get.find<UserController>().userModel.value.followingsCount! + 1;
    if (Get.isRegistered<ProfileViewController>()) {
      ProfileViewController profileViewController =
          Get.find<ProfileViewController>();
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

  ///function to reflect follow effect from post or comments likes listing
  ///
  static reflectFollowFromPostCommentsLikesListing(UserGlobal user) {
    if (Get.isRegistered<PostStatisticsController>()) {
      PostStatisticsController postStatisticsController =
          Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.map((postStatisticsData) {
        postStatisticsData.likers?.map((postLiker) {
          if (postLiker.id == user.id) {
            postLiker.isFollowed = true;
            postLiker.followersCount = (postLiker.followersCount ?? 0) + 1;
          }
        });
      });
      postStatisticsController.update();
    }
  }

  ///function to reflect follow effect from post sharers listing
  ///
  static reflectFollowFromPostSharersListing(UserGlobal user) {
    if (Get.isRegistered<PostStatisticsController>()) {
      PostStatisticsController postStatisticsController =
          Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.map((postStatisticsData) {
        postStatisticsData.shares?.map((postSharer) {
          if (postSharer.id == user.id) {
            postSharer.isFollowed = true;
            postSharer.followersCount = (postSharer.followersCount ?? 0) + 1;
          }
        });
      });
      postStatisticsController.update();
    }
  }
}
