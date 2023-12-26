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
      FollowablePlaces followablePlace, UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    if (isUnfollow!) {
      if (followablePlace == FollowablePlaces.generalSearch ||
          Get.find<DiscoverSearchController>().isGeneralSearch.isTrue) {
        userUnfollowEffectOnGeneralSearch(user, response);
      } else {
        userFollowEffectOnDiscoverSearch(user, response);
      }
      unfollowEffectOnNewsFeed(user, response);
      unfollowEffectOnUserProfileDetails(user);
      reflectUnfollowFromCommentsLikesListing(user);
      userUnfollowEffectOnDiscover(user);
      userUnfollowEffectFromDiscoverSeeAll(user);
      followUnFollowEffectOnUSerFollowingsList(user, response,
          isUnfollow: true);
      followUnFollowEffectOnUSeFollowersList(user, response, isUnfollow: true);
    } else {
      log("in else");
      if (followablePlace == FollowablePlaces.generalSearch ||
          Get.find<DiscoverSearchController>().isGeneralSearch.isTrue) {
        userFollowEffectOnGeneralSearch(user, response);
      } else {
        userFollowEffectOnDiscoverSearch(user, response);
      }
      userFollowEffectOnDiscoverMain(user);
      userFollowEffectOnDiscoverSeeAll(user);
      followEffectOnUserProfileDetails(user, response);
      reflectFollowFromPostCommentsLikesListing(user, response);
      reflectFollowFromPostSharersListing(user, response);
      followUnFollowEffectOnUSerFollowingsList(user, response,
          isUnfollow: false);
      followUnFollowEffectOnUSeFollowersList(user, response, isUnfollow: false);
      followEffectOnNewsFeed(user.id!, response);
    }
  }

  ///functions to reflect user's unfollow action
  ///

  ///user unfollow effect from general search
  ///
  static userUnfollowEffectOnGeneralSearch(
      UserGlobal user, UserGlobal response) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedUsers
        ?.every((element) {
      if (element.id == user.id) {
        element = response;
      }
      return true;
    });
  }

  ///unfollow effect on user's details screen
  ///
  static unfollowEffectOnUserProfileDetails(UserGlobal user) {
    if (Get.find<UserController>().userModel.value.id == user.id) {
      Get.find<UserController>().userModel.value.followingsCount =
          Get.find<UserController>().userModel.value.followingsCount! - 1;
    }
    log("in unfollow");
    if (Get.isRegistered<ProfileViewController>()) {
      ProfileViewController profileViewController =
          Get.find<ProfileViewController>();
      profileViewController.userProfileDetailsList.every((userProfile) {
        if (userProfile.userGlobal?.id == user.id) {
          userProfile.userGlobal?.isFollowed = false;
          userProfile.userGlobal?.followersCount =
              (userProfile.userGlobal?.followersCount ?? 0) - 1;
        }
        profileViewController.update();
        return true;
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
      postStatisticsController.postStatisticsData.every((postStatisticsData) {
        postStatisticsData.likers?.every((postLiker) {
          if (postLiker.id == user.id) {
            postLiker.isFollowed = false;
            postLiker.followersCount = (postLiker.followersCount ?? 0) - 1;
          }
          postStatisticsController.update();
          return true;
        });
        return true;
      });
    }
  }

  ///function to reflect unfollow effect from post sharers listing
  ///
  static reflectUnfollowFromCommentsSharersListing(UserGlobal user) {
    if (Get.isRegistered<PostStatisticsController>()) {
      PostStatisticsController postStatisticsController =
          Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.every((postStatisticsData) {
        postStatisticsData.shares?.every((postSharer) {
          if (postSharer.id == user.id) {
            postSharer.isFollowed = false;
            postSharer.followersCount = (postSharer.followersCount ?? 0) - 1;
          }
          postStatisticsController.update();
          return true;
        });
        return true;
      });
    }
  }

  ///user follow effect functions
  ///

  ///user follow effect on discover search
  ///
  static userFollowEffectOnDiscoverSearch(
      UserGlobal user, UserGlobal response) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedUsers
        ?.removeWhere((element) => element.id == user.id);
    discoverSearchController.update();
  }

  ///user follow effect on discover search
  ///
  static userFollowEffectOnGeneralSearch(UserGlobal user, UserGlobal response) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedUsers
        ?.every((element) {
      if (element.id == user.id) {
        element = response;
      }
      return true;
    });
  }

  ///user follow effect on discover main model
  ///
  static userFollowEffectOnDiscoverMain(UserGlobal user) {
    DiscoverSearchController discoverSearchController =
        Get.find<DiscoverSearchController>();
    log("in user discover main");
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
  static followUnFollowEffectOnUSerFollowingsList(
      UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    log("in profile view followings counter setter");
    if (isUnfollow!) {
      log("in unfollow");
      if (Get.isRegistered<ProfileViewController>() &&
          Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
        ProfileViewController profileViewController =
            Get.find<ProfileViewController>();
        profileViewController.userProfileDetailsList.every((e) {
          if (e.userGlobal?.id == user.id) {
            e.userGlobal = response;
          }
          profileViewController.update();
          return true;
        });
      }
      if (Get.isRegistered<StatesController>()) {
        log("in states controller");
        StatesController statesController = Get.find<StatesController>();
        statesController.statisticsData.last.followings
            ?.removeWhere((element) => element.id == user.id);
        statesController.statisticsData.every((e) {
          e.followers?.every((element) {
            if (element.id == user.id) {
              element = response;
            }
            return true;
          });
          return true;
        });
        statesController.update();
      }
    } else {
      if (Get.isRegistered<ProfileViewController>() &&
          Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
        ProfileViewController profileViewController =
            Get.find<ProfileViewController>();
        profileViewController.userProfileDetailsList.every((e) {
          if (e.userGlobal?.id == user.id) {
            e.userGlobal = response;
          }
          profileViewController.update();
          return true;
        });
        profileViewController.update();
      }
      if (Get.isRegistered<StatesController>()) {
        log("in states follow");
        StatesController statesController = Get.find<StatesController>();
        statesController.statisticsData.every((e) {
          log("in states follow followings");
          statesController.statisticsData.map((e) {
            e.followings?.add(user);
          });
          statesController.update();
          return true;
        });
        statesController.statisticsData.every((e) {
          log("in statistics data");
          e.followers?.every((element) {
            log("in statistics data followers");
            if (element.id == user.id) {
              log("in statistics data followers if");
              element = response;
              element.followersCount = response.followersCount ?? 0;
              Get.find<StatesController>().update();
            }
            return true;
          });
          return true;
        });
        Get.find<StatesController>().update();
      }
    }
  }

  ///followUnfollowEffectOnFollowingsListing
  ///
  static followUnFollowEffectOnUSeFollowersList(
      UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      ProfileViewController profileViewController =
          Get.find<ProfileViewController>();
      log("in followings setting");
      if (isUnfollow!) {
        profileViewController.userProfileDetailsList.every((e) {
          if (e.userGlobal?.id == user.id) {
            e.userGlobal = response;
          }
          profileViewController.update();
          return true;
        });
        if (Get.isRegistered<StatesController>()) {
          StatesController statesController = Get.find<StatesController>();
          statesController.statisticsData.last.followers?.every((element) {
            if (element.id == user.id) {
              element = response;
            }
            statesController.update();
            return true;
          });
          statesController.update();
        }
      } else {
        profileViewController.userProfileDetailsList.every((e) {
          if (e.userGlobal?.id == user.id) {
            e.userGlobal = response;
          }
          profileViewController.update();
          return true;
        });
        if (Get.isRegistered<StatesController>()) {
          StatesController statesController = Get.find<StatesController>();
          statesController.statisticsData.last.followers?.every((element) {
            if (element.id == user.id) {
              element = response;
            }
            statesController.update();
            return true;
          });
          Get.find<StatesController>().update();
        }
      }
      profileViewController.update();
    }
  }

  ///check for follow effect in news feed if user
  ///follow a user which exits in user's newsfeed
  static followEffectOnNewsFeed(int followId, UserGlobal response) {
    HomeController homeController = Get.find<HomeController>();
    homeController.newsFeedListing?.every((element) {
      if (element.user?.id == followId) {
        element.user = response;
      }
      homeController.update();
      return true;
    });
  }

  ///check for unfollow effect in news feed if user
  ///unfollow a user which exits in user's newsfeed
  static unfollowEffectOnNewsFeed(UserGlobal user, UserGlobal response) {
    HomeController homeController = Get.find<HomeController>();
    homeController.newsFeedListing?.every((element) {
      if (element.user?.id == user.id) {
        element.user = response;
      }
      homeController.update();
      return true;
    });
  }

  ///follow effect on current user's states
  ///
  static followEffectOnUserProfileDetails(
      UserGlobal user, UserGlobal response) {
    try {
      if (Get.find<UserController>().userModel.value.id == user.id) {
        Get.find<UserController>().userModel.value.followingsCount =
            Get.find<UserController>().userModel.value.followingsCount! + 1;
      }
      if (Get.isRegistered<ProfileViewController>()) {
        ProfileViewController profileViewController =
            Get.find<ProfileViewController>();
        log("in profile view controller");
        profileViewController.userProfileDetailsList.every((userProfile) {
          log("in profile mapping");
          log("in profile details list => ${userProfile.userGlobal?.toJson()}");
          if (userProfile.userGlobal?.id == user.id) {
            userProfile.userGlobal = response;
          }
          profileViewController.update();
          return true;
        });
      }
    } catch (e) {
      log("Exception in user details follow effect");
    }
  }

  ///function to reflect follow effect from post or comments likes listing
  ///
  static reflectFollowFromPostCommentsLikesListing(
      UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<PostStatisticsController>()) {
      PostStatisticsController postStatisticsController =
          Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.every((postStatisticsData) {
        postStatisticsData.likers?.every((postLiker) {
          if (postLiker.id == user.id) {
            postLiker = response;
          }
          postStatisticsController.update();
          return true;
        });
        postStatisticsController.update();
        return true;
      });
    }
  }

  ///function to reflect follow effect from post sharers listing
  ///
  static reflectFollowFromPostSharersListing(
      UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<PostStatisticsController>()) {
      PostStatisticsController postStatisticsController =
          Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.map((postStatisticsData) {
        postStatisticsData.shares?.map((postSharer) {
          if (postSharer.id == user.id) {
            postSharer = response;
          }
        });
      });
      postStatisticsController.update();
    }
  }
}
