import 'package:get/get.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/statisticsReflectionFunctions/user_follow_unfollow_functions.dart';

class IssuesFollowUnfollowReflectionFunctions {
  static followUnfollowEffectOnIssues(
      FollowablePlaces followablePlace, UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    followUnfollowEffectOnIssuesListing(user, response);
    followUnfollowEffectOnIssuesDetails(user, response);
    UserFollowUnfollowReflectionFunctions
        .followUnFollowEffectOnUserFollowingsList(user, response,
            isUnfollow: isUnfollow);
    UserFollowUnfollowReflectionFunctions
        .followUnFollowEffectOnUserFollowingsCount(user, response,
            isUnfollow: isUnfollow);
  }

  ///check for follow/unfollowEffect on issues listing
  ///
  static followUnfollowEffectOnIssuesListing(
      UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<IssuesController>() &&
        (Get.find<IssuesController>().issuesListing?.isNotEmpty ?? false)) {
      IssuesController issuesController = Get.find<IssuesController>();
      issuesController.issuesListing?.every((element) {
        if (element.id == response.id) {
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
  static followUnfollowEffectOnIssuesDetails(
      UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<IssuesController>() &&
        (Get.find<IssuesController>().issueDetailsList.isNotEmpty)) {
      IssuesController issuesController = Get.find<IssuesController>();
      issuesController.issueDetailsList.every((element) {
        if (element.issueDetails?.page?.user?.id == response.id) {
          element.issueDetails?.page?.user?.isFollowed = response.isFollowed;
          element.issueDetails?.page?.user?.followersCount =
              response.followersCount;
        }
        return true;
      });
      issuesController.update();
    }
  }
}
