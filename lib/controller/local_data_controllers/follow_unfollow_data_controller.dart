import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/local_data_maintain_functions/business_follow_unfollow_reflection_functions.dart';
import 'package:select_elect/local_data_maintain_functions/issue_follow_unfollow_reflection_functions.dart';
import 'package:select_elect/local_data_maintain_functions/organization_follow_unfollow_reflection_functions.dart';
import 'package:select_elect/local_data_maintain_functions/party_follow_unfollow_reflection_functions.dart';
import 'package:select_elect/local_data_maintain_functions/politician_follow_unfollow_reflection_functions.dart';
import 'package:select_elect/local_data_maintain_functions/user_follow_unfollow_functions.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

class FollowUnFollowDataController extends GetxController implements GetxService {
  followUnFollowOnTap(UserGlobal user, FollowablePlaces followablePlace,
      {PageTypeEnums? pageType = PageTypeEnums.Politician, bool? isGeneralSearch = false}) async {
    if (user.isFollowed == true) {
      await unFollowOnTap(
          user, Get.find<UserController>().userModel.value.id!, followablePlace, pageType!,
          isGeneralSearch: isGeneralSearch);
    } else {
      await followOnTap(
        user,
        Get.find<UserController>().userModel.value.id!,
        followablePlace,
        pageType!,
        isGeneralSearch: isGeneralSearch,
      );
    }
  }

  ///Follow on tap
  ///
  /// on tap function of follow button
  followOnTap(UserGlobal user, int followerId, FollowablePlaces followablePlace, PageTypeEnums type,
      {bool? isGeneralSearch = false}) async {
    GeneralResponseModel? generalResponseModel =
        await Get.find<CommonApiController>().followRequest(user.id!, followerId);
    try {
      if (generalResponseModel?.status?.success == true) {
        followEffect(followablePlace, user, type, UserGlobal.fromJson(generalResponseModel?.data));
      }
    } catch (e) {
      log("exception in follow => ${e.toString()}");
    }
  }

  ///function to handle follow effect anywhere from the app
  ///
  followEffect(FollowablePlaces followablePlace, UserGlobal user, PageTypeEnums pageType,
      UserGlobal response) {
    followUnfollowEffectOnNewsFeed(user.id!, response, isUnfollow: false);
    if (pageType == PageTypeEnums.Politician) {
      PoliticianFollowUnfollowReflectionFunctions.followUnfollowEffectOnPoliticians(
          followablePlace, user, response,
          isUnfollow: false);
      update();
    } else if (pageType == PageTypeEnums.Political_Party) {
      PartyFollowUnfollowReflectionFunctions.followUnfollowEffectOnParties(
          followablePlace, user, response,
          isUnfollow: false);
      update();
    } else if (pageType == PageTypeEnums.Organization) {
      OrganizationFollowUnfollowReflectionFunctions.followUnfollowEffectOnOrganizations(
          followablePlace, user, response,
          isUnfollow: false);
      update();
    } else if (pageType == PageTypeEnums.Business) {
      BusinessFollowUnfollowReflectionFunctions.followUnfollowEffectOnBusiness(
          followablePlace, user, response,
          isUnfollow: false);
      update();
    } else if (pageType == PageTypeEnums.User) {
      UserFollowUnfollowReflectionFunctions.followUnfollowEffectOnUsers(
          followablePlace, user, response,
          isUnfollow: false);
      update();
    } else if (pageType == PageTypeEnums.Issue) {
      IssuesFollowUnfollowReflectionFunctions.followUnfollowEffectOnIssues(
          followablePlace, user, response,
          isUnfollow: false);
      update();
    } else if (followablePlace == FollowablePlaces.newsFeedListing) {
      log("news feed followable place");
      try {
        PoliticianFollowUnfollowReflectionFunctions.followUnfollowEffectOnPoliticians(
            followablePlace, user, response,
            isUnfollow: false);
        PartyFollowUnfollowReflectionFunctions.followUnfollowEffectOnParties(
            followablePlace, user, response,
            isUnfollow: false);
        OrganizationFollowUnfollowReflectionFunctions.followUnfollowEffectOnOrganizations(
            followablePlace, user, response,
            isUnfollow: false);
        BusinessFollowUnfollowReflectionFunctions.followUnfollowEffectOnBusiness(
            followablePlace, user, response,
            isUnfollow: false);
        UserFollowUnfollowReflectionFunctions.followUnfollowEffectOnUsers(
            followablePlace, user, response,
            isUnfollow: false);
        IssuesFollowUnfollowReflectionFunctions.followUnfollowEffectOnIssues(
            followablePlace, user, response,
            isUnfollow: false);
      } catch (e) {
        log("Exception in follow reflection for news feed => ${e.toString()}");
      }
    }
  }

  ///unfollow button on tap
  ///
  ///

  /// unfollow on tap
  ///
  unFollowOnTap(
      UserGlobal user, int unFollowerId, FollowablePlaces followablePlace, PageTypeEnums type,
      {bool? isGeneralSearch = false}) async {
    GeneralResponseModel? generalResponseModel =
        await Get.find<CommonApiController>().unfollowRequest(user.id!, unFollowerId);
    try {
      if (generalResponseModel?.status?.success == true) {
        log("New followed status on unfollow => ${UserGlobal.fromJson(generalResponseModel!.data).isFollowed}");
        log("New followers count on unfollow => ${UserGlobal.fromJson(generalResponseModel.data).followersCount}");
        unFollowEffect(
          followablePlace,
          user,
          UserGlobal.fromJson(generalResponseModel.data),
          type,
        );
        update();
      }
    } catch (e) {
      log("exception in unfollow decrement ${e.toString()}");
    }
  }

  ///function to handle unfollow effect anywhere from the app
  ///
  unFollowEffect(FollowablePlaces followablePlace, UserGlobal user, UserGlobal response,
      PageTypeEnums pageType) {
    followUnfollowEffectOnNewsFeed(user.id!, response, isUnfollow: true);
    if (pageType == PageTypeEnums.Politician) {
      PoliticianFollowUnfollowReflectionFunctions.followUnfollowEffectOnPoliticians(
          followablePlace, user, response,
          isUnfollow: true);
      update();
    } else if (pageType == PageTypeEnums.Political_Party) {
      PartyFollowUnfollowReflectionFunctions.followUnfollowEffectOnParties(
          followablePlace, user, response,
          isUnfollow: true);
      update();
    } else if (pageType == PageTypeEnums.Organization) {
      OrganizationFollowUnfollowReflectionFunctions.followUnfollowEffectOnOrganizations(
          followablePlace, user, response,
          isUnfollow: true);
      update();
    } else if (pageType == PageTypeEnums.Business) {
      BusinessFollowUnfollowReflectionFunctions.followUnfollowEffectOnBusiness(
          followablePlace, user, response,
          isUnfollow: true);
      update();
    } else if (pageType == PageTypeEnums.User) {
      UserFollowUnfollowReflectionFunctions.followUnfollowEffectOnUsers(
          followablePlace, user, response,
          isUnfollow: true);
      update();
    } else if (pageType == PageTypeEnums.Issue) {
      IssuesFollowUnfollowReflectionFunctions.followUnfollowEffectOnIssues(
          followablePlace, user, response,
          isUnfollow: true);
      update();
    }
  }

  ///politicians followers count On tap
  ///
  politicianFollowersCountOnTap(Page page, {bool? isPrivate = false}) async {
    Get.find<HomeController>().tabController.animateTo(0);
    Get.put(StatesController());
    await Get.find<StatesController>().updatePageStatesTotalCount(page, PageTypeEnums.Politician);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
    Get.find<StatesController>().getStatesListing(page.id!,
        action: StatesEnums.Volunteers.name, type: PageTypeEnums.Page.name);
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Endorsements.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routePoliticianProfileStats,
      arguments: [isPrivate, page.displayName ?? ""],
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }

  ///party of organization's followers count On tap
  ///
  partyOrganizationFollowersCountOnTap(Page page, {isPrivate = false}) async {
    Get.find<PartyController>().tabController?.animateTo(0);
    Get.put(StatesController());
    await Get.find<StatesController>()
        .updatePageStatesTotalCount(page, PageTypeEnums.Political_Party);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
    if (Get.find<PartyController>().isParty.isTrue) {
      Get.find<StatesController>().getStatesListing(page.user!.id!,
          action: StatesEnums.Endorsements.name, type: PageTypeEnums.User.name);
    }
    Get.find<StatesController>()
        .getStatesListing(page.user!.id!, action: StatesEnums.Endorsed.name);

    Get.find<StatesController>().getStatesListing(page.id!,
        action: StatesEnums.Volunteers.name, type: PageTypeEnums.Page.name);
    Get.toNamed(
      routeViewPartyStat,
      arguments: true,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }

  ///
  ///business(vendor) followers count On tap
  ///
  businessFollowersCountOnTap(Page page, {bool? isPrivate = false}) async {
    Get.find<VendorController>().tabController?.animateTo(0);
    Get.put(StatesController());
    await Get.find<StatesController>().updatePageStatesTotalCount(page, PageTypeEnums.Business);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
    Get.toNamed(
      routeViewVendorStats,
      arguments: isPrivate,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }

  ///
  ///Issue's followers count On tap
  ///
  issueFollowersCountOnTap(Page page, {bool? isPrivate = false}) async {
    Get.find<IssuesController>().tabController?.animateTo(0);
    Get.put(StatesController());
    await Get.find<StatesController>().updatePageStatesTotalCount(page, PageTypeEnums.Business);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>()
        .getStatesListing(page.id!, action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
    Get.toNamed(
      routeViewIssueStats,
      arguments: isPrivate,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }

  ///user followings count on tap
  ///
  userFollowingsCountOnTap(UserGlobal userGlobal) async {
    Get.find<UserController>().timelineInfoTabController.animateTo(1);
    Get.put(StatesController());
    await Get.find<StatesController>().updateUserStatesTotalCount(userGlobal, PageTypeEnums.User);
    Get.find<StatesController>().statisticsData.last.userId = userGlobal.id!;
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
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }

  ///user's followers count On tap
  ///
  userFollowersCountOnTap(UserGlobal userGlobal) async {
    Get.find<UserController>().timelineInfoTabController.animateTo(0);
    Get.put(StatesController());
    await Get.find<StatesController>().updateUserStatesTotalCount(userGlobal, PageTypeEnums.User);
    Get.find<StatesController>().statisticsData.last.userId = userGlobal.id!;
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Endorsed.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(userGlobal.id!,
        action: StatesEnums.Volunteered.name, type: PageTypeEnums.User.name);
    Get.toNamed(
      routeMyInfo,
    )?.then((value) {
      if (Get.isRegistered<StatesController>()) {
        if (Get.find<StatesController>().statisticsData.isNotEmpty) {
          Get.find<StatesController>().statisticsData.removeLast();
        }
      }
    });
  }

  ///follow/unfollow effect on news feed listing
  static followUnfollowEffectOnNewsFeed(int followId, UserGlobal response,
      {bool isUnfollow = false}) {
    log("follow effect on news feed");
    HomeController homeController = Get.find<HomeController>();
    homeController.newsFeedListing?.every((element) {
      if (element.user?.id == followId) {
        element.user?.followersCount = response.followersCount;
        element.user?.isFollowed = response.isFollowed;
      }
      homeController.update();
      return true;
    });
  }

  ///
  ///routing to details screen from followings listing
  ///
  goToDetailsScreens(bool? fromFollowers, UserGlobal following) {
    if (fromFollowers!) {
      ///Todo :- following.id == Get.find<UserController>().userModel.value.id (verify this)
      Get.put(ProfileViewController());
      Get.find<ProfileViewController>().goToUserDetailsScreen(
        following.id!,
        isPublicView: following.id == Get.find<UserController>().userModel.value.id ? false : true,
      );
    } else {
      if (following.pageId != null && following.page?.pageableId != null) {
        if (following.page?.pageableType == PageTypeEnums.Politician.name) {
          Get.put(PoliticianController(isPrivateView: false.obs));

          ///Todo :-- Page id is not available- navigation is not working
          if (Get.isRegistered<PoliticianController>()) {
            Get.find<PoliticianController>()
                .goToMyPoliticianDetailScreen(true, following.page!.pageableId!);
          }
        } else if (following.page?.pageableType ==
            PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
          Get.find<DiscoverSearchController>().goToPartyDetailsScreen(
              following.page!.pageableId!, following.page!.id!,
              isPrivate: false);
        } else if (following.page?.pageableType == PageTypeEnums.Organization.name) {
          Get.find<DiscoverSearchController>().goToOrganizationDetailsScreen(
              following.page!.pageableId!, following.page!.id!,
              isPrivate: false);
        } else if (following.page?.pageableType == PageTypeEnums.Business.name) {
          Get.find<DiscoverSearchController>().goToVendorDetailsScreen(
              following.page!.pageableId!, following.page!.id!,
              isPrivate: false);
        } else if (following.page?.pageableType == PageTypeEnums.Issue.name) {
          Get.put(IssuesController());
          Get.find<IssuesController>().goToIssueDetailScreen(following.page!.pageableId!);
        }
      } else {
        Get.put(ProfileViewController());
        Get.find<ProfileViewController>().goToUserDetailsScreen(
          following.id!,
          isPublicView: true,
        );
      }
    }
  }
}
