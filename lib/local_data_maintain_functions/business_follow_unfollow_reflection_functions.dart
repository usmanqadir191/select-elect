import 'dart:developer';
import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/local_data_maintain_functions/user_follow_unfollow_functions.dart';
import 'package:select_elect/model/global/user_global.dart';

class BusinessFollowUnfollowReflectionFunctions {
  ///main function to reflect the impact of follow or unfollow action
  ///
  static followUnfollowEffectOnBusiness(
      FollowablePlaces followablePlace, UserGlobal user, UserGlobal response,
      {bool? isUnfollow = false}) {
    businessFollowUnfollowEffectOnGeneralSearch(user, response);
    businessFollowUnfollowEffectOnDiscover(user, response);
    businessFollowUnfollowEffectFromDiscoverSeeAll(user, response);
    followUnfollowEffectOnFollowedBusiness(user, response);
    businessFollowUnfollowEffectOnDiscover(user, response);
    followUnFollowEffectOnBusinessProfileDetails(user, response);
    UserFollowUnfollowReflectionFunctions.followUnFollowEffectOnUserFollowingsList(user, response,
        isUnfollow: isUnfollow);
    UserFollowUnfollowReflectionFunctions.followUnFollowEffectOnUserFollowingsCount(user, response,
        isUnfollow: isUnfollow);
  }

  ///functions to reflect business's unfollow action
  ///

  ///business unfollow effect from general search
  ///
  static businessFollowUnfollowEffectOnGeneralSearch(UserGlobal user, UserGlobal response) {
    log("unfollow general search");
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedVendors?.every((element) {
      if (element.page?.user?.id == user.id) {
        element.page?.user?.isFollowed = response.isFollowed;
        element.page?.user?.followersCount = response.followersCount;
      }
      return true;
    });
    discoverSearchController.update();
  }

  ///unfollow effect on discover main, and discover search screen
  ///
  static businessFollowUnfollowEffectOnDiscover(UserGlobal user, UserGlobal response) {
    log("unfollow on discover");
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    if (discoverSearchController.discoverMainModel != null &&
        discoverSearchController.discoverMainModel?.suggestedVendors != null) {
      {
        discoverSearchController.discoverMainModel?.suggestedVendors?.every((element) {
          if (element.page?.user?.id == user.id) {
            element.page?.user?.isFollowed = response.isFollowed;
            element.page?.user?.followersCount = response.followersCount;
          }
          return true;
        });
      }
    }
    discoverSearchController.update();
  }

  ///business unfollow effect discover see all
  ///
  static businessFollowUnfollowEffectFromDiscoverSeeAll(UserGlobal user, UserGlobal response) {
    log("unfollow in discover see all");
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    if (discoverSearchController.suggestedVendorsListing?.isNotEmpty ?? false) {
      {
        discoverSearchController.suggestedVendorsListing!.every((element) {
          if (element.page?.user?.id == user.id) {
            element.page?.user?.followersCount = response.followersCount;
            element.page?.user?.isFollowed = response.isFollowed;
          }
          return true;
        });
      }
      discoverSearchController.update();
    }
  }

  ///follow effect on business details
  ///
  static followUnFollowEffectOnBusinessProfileDetails(UserGlobal user, UserGlobal response) {
    log("follow on profile details");
    if (Get.isRegistered<VendorController>()) {
      VendorController vendorController = Get.find<VendorController>();
      vendorController.vendorOrBusinessDetail?.page?.user?.isFollowed = response.isFollowed;
      vendorController.vendorOrBusinessDetail?.page?.user?.followersCount = response.followersCount;
      vendorController.update();
    }
  }

  ///check for unfollow effect on followed businesses if user
  ///unfollow an business which exits in followed businesses
  static followUnfollowEffectOnFollowedBusiness(UserGlobal user, UserGlobal response) {
    if (Get.isRegistered<VendorController>()) {
      VendorController vendorController = Get.find<VendorController>();
      vendorController.followingVendors?.every((element) {
        if (element.id == user.id) {
          element.isFollowed = response.isFollowed;
          element.followersCount = response.followersCount;
        }
        return true;
      });
      vendorController.update();
    }
  }
}
