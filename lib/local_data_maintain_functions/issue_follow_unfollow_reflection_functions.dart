import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/local_data_maintain_functions/user_follow_unfollow_functions.dart';
import 'package:select_elect/model/global/user_global.dart';

class IssuesFollowUnfollowReflectionFunctions {
  static followUnfollowEffectOnIssues(
      FollowablePlaces followablePlace, UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    followUnfollowEffectOnNewsFeedListing(user, response);
    followUnfollowEffectOnIssuesListing(user, response);
    followUnfollowEffectOnIssuesSearch(user, response);
    followUnfollowEffectOnDiscoverSeeAll(user, response);
    followUnfollowEffectOnDiscoverIssue(user, response);
    followUnfollowEffectOnIssuesDetails(user, response);
    UserFollowUnfollowReflectionFunctions.followUnFollowEffectOnUserFollowingsList(user, response,
        isUnfollow: isUnfollow);
    UserFollowUnfollowReflectionFunctions.followUnFollowEffectOnUserFollowingsCount(user, response,
        isUnfollow: isUnfollow);
  }

  ///check for follow/unfollowEffect on newsfeed
  ///
  static followUnfollowEffectOnNewsFeedListing(UserGlobal user, UserGlobal response) {
    if (Get.find<HomeController>().newsFeedListing?.isNotEmpty ?? false) {
      Get.find<HomeController>().newsFeedListing?.every((element) {
        if (element.user?.page?.user?.id == user.id) {
          element.user?.page?.user?.isFollowed = response.isFollowed;
          element.user?.page?.user?.followersCount = response.followersCount;
        }
        return true;
      });
      Get.find<HomeController>().update();
    }
  }

  ///check for follow/unfollowEffect on issues listing
  ///
  static followUnfollowEffectOnIssuesListing(UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<IssuesController>() &&
        (Get.find<IssuesController>().issuesListing?.isNotEmpty ?? false)) {
      IssuesController issuesController = Get.find<IssuesController>();
      issuesController.issuesListing?.every((element) {
        if (element.page?.user?.id == user.id) {
          element.page?.user?.isFollowed = response.isFollowed;
          element.page?.user?.followersCount = response.followersCount;
        }
        return true;
      });
      issuesController.update();
    }
  }

  ///check for follow/unfollowEffect on issues details
  ///
  static followUnfollowEffectOnIssuesDetails(UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<IssuesController>() &&
        (Get.find<IssuesController>().issueDetailsList.isNotEmpty)) {
      IssuesController issuesController = Get.find<IssuesController>();
      issuesController.issueDetailsList.every((element) {
        if (element.issueDetails?.page?.user?.id == response.id) {
          element.issueDetails?.page?.user?.isFollowed = response.isFollowed;
          element.issueDetails?.page?.user?.followersCount = response.followersCount;
        }
        return true;
      });
      issuesController.update();
    }
  }

  ///check for follow/unfollow effect issues search
  ///
  static followUnfollowEffectOnIssuesSearch(UserGlobal user, UserGlobal response) {
    DiscoverSearchController searchController = Get.find<DiscoverSearchController>();
    if (searchController.discoverSearchModel?.suggestedIssues?.isNotEmpty ?? false) {
      searchController.discoverSearchModel?.suggestedIssues?.every((element) {
        if (element.page?.user?.id == response.id) {
          element.page?.user?.isFollowed = response.isFollowed;
          element.page?.user?.followersCount = response.followersCount;
        }
        return true;
      });
      searchController.update();
    }
  }

  ///check for follow/unfollow effect issues in discover
  ///
  static followUnfollowEffectOnDiscoverIssue(UserGlobal user, UserGlobal response) {
    DiscoverSearchController searchController = Get.find<DiscoverSearchController>();
    if (searchController.discoverMainModel?.suggestedIssues?.isNotEmpty ?? false) {
      searchController.discoverMainModel?.suggestedIssues?.every((element) {
        if (element.page?.user?.id == response.id) {
          element.page?.user?.isFollowed = response.isFollowed;
          element.page?.user?.followersCount = response.followersCount;
        }
        return true;
      });
      searchController.update();
    }
  }

  ///check for follow/unfollow effect issues in discover see all
  ///
  static followUnfollowEffectOnDiscoverSeeAll(UserGlobal user, UserGlobal response) {
    DiscoverSearchController searchController = Get.find<DiscoverSearchController>();
    if (searchController.suggestedIssuesListing?.isNotEmpty ?? false) {
      searchController.suggestedIssuesListing?.every((element) {
        if (element.page?.user?.id == response.id) {
          element.page?.user?.isFollowed = response.isFollowed;
          element.page?.user?.followersCount = response.followersCount;
        }
        return true;
      });
      searchController.update();
    }
  }
}
