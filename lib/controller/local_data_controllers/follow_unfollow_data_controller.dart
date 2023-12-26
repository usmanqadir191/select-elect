import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/statisticsReflectionFunctions/business_follow_unfollow_reflection_functions.dart';
import 'package:select_elect/statisticsReflectionFunctions/organization_follow_unfollow_reflection_functions.dart';
import 'package:select_elect/statisticsReflectionFunctions/party_follow_unfollow_reflection_functions.dart';
import 'package:select_elect/statisticsReflectionFunctions/politician_follow_unfollow_reflection_functions.dart';
import 'package:select_elect/statisticsReflectionFunctions/user_follow_unfollow_functions.dart';

class FollowUnFollowDataController extends GetxController
    implements GetxService {
  followUnFollowOnTap(UserGlobal user, FollowablePlaces followablePlace,
      {PageTypeEnums? pageType = PageTypeEnums.Politician,
      bool? isGeneralSearch = false}) async {
    if (user.isFollowed == true) {
      await unFollowOnTap(user, Get.find<UserController>().userModel.value.id!,
          followablePlace, pageType!,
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
  followOnTap(UserGlobal user, int followerId, FollowablePlaces followablePlace,
      PageTypeEnums type,
      {bool? isGeneralSearch = false}) async {
    GeneralResponseModel? generalResponseModel =
        await Get.find<CommonApiController>()
            .followRequest(user.id!, followerId);

    try {
      if (generalResponseModel?.status?.success == true) {
        followEffect(followablePlace, user, type,
            UserGlobal.fromJson(generalResponseModel!.data));
      }
    } catch (e) {
      log("exception in follow => ${e.toString()}");
    }
  }

  ///function to handle follow effect anywhere from the app
  ///
  followEffect(FollowablePlaces followablePlace, UserGlobal user,
      PageTypeEnums pageType, UserGlobal response) {
    if (pageType == PageTypeEnums.Politician) {
      PoliticianFollowUnfollowReflectionFunctions
          .followUnfollowEffectOnPoliticians(followablePlace, user, response,
              isUnfollow: false);
      update();
    } else if (pageType == PageTypeEnums.Political_Party) {
      PartyFollowUnfollowReflectionFunctions.followUnfollowEffectOnParties(
          followablePlace, user, response,
          isUnfollow: false);
      update();
    } else if (pageType == PageTypeEnums.Organization) {
      OrganizationFollowUnfollowReflectionFunctions
          .followUnfollowEffectOnOrganizations(followablePlace, user, response,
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
    } else if (followablePlace == FollowablePlaces.newsFeedListing) {
      log("news feed followable place");
      try {
        PoliticianFollowUnfollowReflectionFunctions
            .followUnfollowEffectOnPoliticians(followablePlace, user, response,
                isUnfollow: false);
        PartyFollowUnfollowReflectionFunctions.followUnfollowEffectOnParties(
            followablePlace, user, response,
            isUnfollow: false);
        OrganizationFollowUnfollowReflectionFunctions
            .followUnfollowEffectOnOrganizations(
                followablePlace, user, response,
                isUnfollow: false);
        BusinessFollowUnfollowReflectionFunctions
            .followUnfollowEffectOnBusiness(followablePlace, user, response,
                isUnfollow: false);
        UserFollowUnfollowReflectionFunctions.followUnfollowEffectOnUsers(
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
  unFollowOnTap(UserGlobal user, int unFollowerId,
      FollowablePlaces followablePlace, PageTypeEnums type,
      {bool? isGeneralSearch = false}) async {
    GeneralResponseModel? generalResponseModel =
        await Get.find<CommonApiController>()
            .unfollowRequest(user.id!, unFollowerId);
    try {
      if (generalResponseModel?.status?.success == true) {
        unFollowEffect(
          followablePlace,
          user,
          UserGlobal.fromJson(generalResponseModel!.data),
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
  unFollowEffect(FollowablePlaces followablePlace, UserGlobal user,
      UserGlobal response, PageTypeEnums pageType) {
    if (pageType == PageTypeEnums.Politician) {
      PoliticianFollowUnfollowReflectionFunctions
          .followUnfollowEffectOnPoliticians(followablePlace, user, response,
              isUnfollow: true);
      update();
    } else if (pageType == PageTypeEnums.Political_Party) {
      PartyFollowUnfollowReflectionFunctions.followUnfollowEffectOnParties(
          followablePlace, user, response,
          isUnfollow: true);
      update();
    } else if (pageType == PageTypeEnums.Organization) {
      OrganizationFollowUnfollowReflectionFunctions
          .followUnfollowEffectOnOrganizations(followablePlace, user, response,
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
    }
  }

  ///politicians followers count On tap
  ///
  politicianFollowersCountOnTap(Page page, {bool? isPrivate = false}) {
    Get.find<HomeController>().tabController.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updatePageStatesTotalCount(page);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(page.id!,
        action: StatesEnums.Likers.name, type: PageTypeEnums.User.name);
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
  partyOrganizationFollowersCountOnTap(Page page, {isPrivate = false}) {
    Get.find<PartyController>().tabController?.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updatePageStatesTotalCount(page);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(page.id!,
        action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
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
  businessFollowersCountOnTap(Page page, {bool? isPrivate = false}) {
    Get.find<VendorController>().tabController?.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updatePageStatesTotalCount(page);
    Get.find<StatesController>().statisticsData.last.pageId = page.id!;
    Get.find<StatesController>().statisticsData.last.userId = page.user!.id!;
    Get.find<StatesController>().getStatesListing(page.user!.id!,
        action: StatesEnums.Followers.name, type: PageTypeEnums.User.name);
    Get.find<StatesController>().getStatesListing(page.id!,
        action: StatesEnums.Likers.name, type: PageTypeEnums.Page.name);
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

  ///user followings count on tap
  ///
  userFollowingsCountOnTap(UserGlobal userGlobal) {
    Get.find<UserController>().timelineInfoTabController.animateTo(1);
    Get.put(StatesController());
    Get.find<StatesController>().updateUserStatesTotalCount(userGlobal);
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
  userFollowersCountOnTap(UserGlobal userGlobal) {
    Get.find<UserController>().timelineInfoTabController.animateTo(0);
    Get.put(StatesController());
    Get.find<StatesController>().updateUserStatesTotalCount(userGlobal);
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
}
