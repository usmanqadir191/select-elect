import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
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
    userUnfollowEffectOnGeneralSearch(user, response);
    followUnfollowEffectOnUserProfileDetails(user, response);
    reflectUnfollowFromPostCommentsLikesListing(user, response);
    userFollowUnfollowEffectOnDiscover(user, response);
    userUnfollowEffectFromDiscoverSeeAll(user, response);
    followUnFollowEffectOnUserFollowingsList(user, response, isUnfollow: isUnfollow);
    followUnFollowEffectOnUserFollowingsCount(user, response, isUnfollow: isUnfollow);
    followUnFollowEffectOnFollowersList(user, response, isUnfollow: isUnfollow);
    reflectFollowFromPostSharersListing(user, response);
    followUnfollowEffectOnEventHost(user, response);
  }

  ///functions to reflect user's unfollow action
  ///

  ///user unfollow effect from general search
  ///
  static userUnfollowEffectOnGeneralSearch(UserGlobal user, UserGlobal response) {
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedUsers?.every((element) {
      if (element.id == user.id) {
        element.followersCount = response.followersCount;
        element.isFollowed = response.isFollowed;
      }

      return true;
    });
    discoverSearchController.update();
  }

  ///unfollow effect on user's details screen
  ///
  static followUnfollowEffectOnUserProfileDetails(UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<ProfileViewController>()) {
      ProfileViewController profileViewController = Get.find<ProfileViewController>();
      profileViewController.userProfileDetailsList.every((userProfile) {
        if (userProfile.userGlobal?.id == user.id) {
          userProfile.userGlobal?.followersCount = response.followersCount;
          userProfile.userGlobal?.isFollowed = response.isFollowed;
        }
        return true;
      });
      profileViewController.update();
    }
  }

  ///unfollow effect on discover main, and discover search screen
  ///
  static userFollowUnfollowEffectOnDiscover(UserGlobal user, UserGlobal response) {
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedUsers != null) {
      discoverSearchController.discoverMainModel?.suggestedUsers ??= [];
      discoverSearchController.discoverMainModel!.suggestedUsers?.every((element) {
        if (element.id == user.id) {
          element.isFollowed = response.isFollowed;
          element.followersCount = response.followersCount;
        }
        return true;
      });
    }
    discoverSearchController.update();
  }

  ///user unfollow effect discover see all users
  ///
  static userUnfollowEffectFromDiscoverSeeAll(UserGlobal user, UserGlobal response) {
    log("in see all");
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedUsersListing != null &&
        (discoverSearchController.suggestedUsersListing?.isNotEmpty ?? false)) {
      discoverSearchController.suggestedUsersListing?.every((element) {
        if (element.id == user.id) {
          element.isFollowed = response.isFollowed;
          element.followersCount = response.followersCount;
        }
        return true;
      });
      discoverSearchController.update();
    }
  }

  ///function to reflect unfollow effect from post or comments likes listing
  ///
  static reflectUnfollowFromPostCommentsLikesListing(UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<PostStatisticsController>() &&
        Get.find<PostStatisticsController>().postStatisticsData.isNotEmpty) {
      PostStatisticsController postStatisticsController = Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.every((postStatisticsData) {
        postStatisticsData.likers?.every((postLiker) {
          if (postLiker.id == user.id) {
            postLiker.isFollowed = response.isFollowed;
            postLiker.followersCount = response.followersCount;
          }
          return true;
        });
        return true;
      });
      postStatisticsController.update();
    }
  }

  ///function to reflect unfollow effect from post sharers listing
  ///
  static reflectUnfollowFromPostSharersListing(UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<PostStatisticsController>() &&
        Get.find<PostStatisticsController>().postStatisticsData.isNotEmpty) {
      PostStatisticsController postStatisticsController = Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.every((postStatisticsData) {
        postStatisticsData.shares?.every((postSharer) {
          if (postSharer.id == user.id) {
            postSharer.isFollowed = response.isFollowed;
            postSharer.followersCount = response.followersCount;
          }
          return true;
        });
        return true;
      });
      postStatisticsController.update();
    }
  }

  ///followUnfollowEffectOnFollowingsListing
  ///
  static followUnFollowEffectOnUserFollowingsList(UserGlobal user, UserGlobal response,
      {isUnfollow = false}) {
    log("in followings listing");
    if (Get.isRegistered<StatesController>() &&
        Get.find<StatesController>().statisticsData.isNotEmpty) {
      StatesController statesController = Get.find<StatesController>();
      if (isUnfollow) {
        statesController.statisticsData.last.followings
            ?.removeWhere((element) => element.id == user.id);
      } else {
        statesController.statisticsData.last.followings?.add(response);
      }
    }
  }

  ///followUnfollowEffectOnFollowingsCount
  ///
  static followUnFollowEffectOnUserFollowingsCount(UserGlobal user, UserGlobal response,
      {isUnfollow = false}) {
    log("in followings count");
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      ProfileViewController profileViewController = Get.find<ProfileViewController>();
      profileViewController.userProfileDetailsList.every((userProfile) {
        if (userProfile.userGlobal?.id == Get.find<UserController>().userModel.value.id) {
          if (isUnfollow) {
            userProfile.userGlobal?.followingsCount =
                (userProfile.userGlobal?.followingsCount ?? 0) - 1;
          } else {
            userProfile.userGlobal?.followingsCount =
                (userProfile.userGlobal?.followingsCount ?? 0) + 1;
          }
        }
        return true;
      });
      profileViewController.update();
    }
    if (Get.isRegistered<StatesController>() &&
        Get.find<StatesController>().statisticsData.isNotEmpty) {
      StatesController statesController = Get.find<StatesController>();
      statesController.statisticsData.every((statistics) {
        if (statistics.userId == Get.find<UserController>().userModel.value.id) {
          if (isUnfollow) {
            statistics.followingsCount = (statistics.followingsCount ?? 0) - 1;
          } else {
            statistics.followingsCount = (statistics.followingsCount ?? 0) + 1;
          }
        }
        return true;
      });
      statesController.update();
    }
  }

  ///follow unfollow effect on followers Listing
  ///
  static followUnFollowEffectOnFollowersList(UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    if (Get.isRegistered<StatesController>() &&
        Get.find<StatesController>().statisticsData.isNotEmpty) {
      log("in followers listing");
      StatesController statesController = Get.find<StatesController>();
      statesController.statisticsData.every((statistics) {
        statistics.followers?.every((element) {
          if (element.id == user.id) {
            element.isFollowed = response.isFollowed;
            element.followersCount = response.followersCount;
          }
          return true;
        });
        return true;
      });
      statesController.update();
    }
  }

  ///check for unfollow effect in news feed if user
  ///unfollow a user which exits in user's newsfeed
  static followUnfollowEffectOnNewsFeed(UserGlobal user, UserGlobal response) {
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

  ///function to reflect follow effect from post or comments likes listing
  ///
  static reflectFollowFromPostCommentsLikesListing(UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<PostStatisticsController>()) {
      PostStatisticsController postStatisticsController = Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.every((postStatisticsData) {
        postStatisticsData.likers?.every((postLiker) {
          if (postLiker.id == user.id) {
            postLiker.isFollowed = response.isFollowed;
            postLiker.followersCount = response.followersCount;
          }
          return true;
        });
        return true;
      });
      postStatisticsController.update();
    }
  }

  ///function to reflect follow effect from post sharers listing
  ///
  static reflectFollowFromPostSharersListing(UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<PostStatisticsController>()) {
      PostStatisticsController postStatisticsController = Get.find<PostStatisticsController>();
      postStatisticsController.postStatisticsData.every((postStatisticsData) {
        postStatisticsData.shares?.every((postSharer) {
          if (postSharer.id == user.id) {
            postSharer.isFollowed = response.isFollowed;
            postSharer.followersCount = response.followersCount;
          }
          return true;
        });
        return true;
      });
      postStatisticsController.update();
    }
  }

  ///function to reflect follow effect from post sharers listing
  ///
  static followUnfollowEffectOnEventHost(UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<EventController>()) {
      EventController eventController = Get.find<EventController>();
      eventController.eventsDetails.every((eventDetails) {
        if (eventDetails.eventDetails?.eventHost?.id == user.id) {
          eventDetails.eventDetails?.eventHost?.isFollowed = response.isFollowed;
          eventDetails.eventDetails?.eventHost?.followersCount = response.followersCount ?? 0;
        }
        return true;
      });
      eventController.update();
    }
  }
}
