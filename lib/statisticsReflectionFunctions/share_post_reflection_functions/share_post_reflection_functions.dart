import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';

class SharePostReflectionFunction {
  ///like post reflection for all type of timelines
  ///
  sharePostReflectionForAllTypeOfTimelines(int postId) {
    sharePostEffectOnTimeline(postId);
    sharePostEffectForPoliticianTimeline(postId);
    sharePostEffectForPartyOrgaTimeline(postId);
    sharePostEffectForBusinessTimeline(postId);
    sharePostEffectForUserTimeline(postId);
    sharePostEffectForSearch(postId);
    sharePostEffectOnPostDetails(postId);
  }

  ///share post effect for newsfeed
  ///
  sharePostEffectOnTimeline(int postId) {
    if (Get.isRegistered<HomeController>()) {
      HomeController homeController = Get.find<HomeController>();
      int? index = homeController.newsFeedListing?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        homeController.newsFeedListing?[index].sharesCount =
            (homeController.newsFeedListing?[index].sharesCount ?? 0) + 1;
        homeController.newsFeedListing?[index].isLiked = true;
      }
      homeController.update();
    }
  }

  ///share post effect for politician's timeline
  ///
  sharePostEffectForPoliticianTimeline(int postId) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      int? index = politicianController.politicianDetailList.last.timelineListing
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        politicianController.politicianDetailList.last.timelineListing?[index].likesCount =
            (politicianController.politicianDetailList.last.timelineListing?[index].likesCount ??
                    0) +
                1;
        politicianController.politicianDetailList.last.timelineListing?[index].isLiked = true;
      }
      politicianController.update();
    }
  }

  ///share post effect for party and organization timeline
  ///
  sharePostEffectForPartyOrgaTimeline(int postId) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      int? index = partyController.timelineListing?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        partyController.timelineListing?[index].sharesCount =
            (partyController.timelineListing?[index].sharesCount ?? 0) + 1;
      }
      partyController.update();
    }
  }

  ///share post effect for business timeline
  ///
  sharePostEffectForBusinessTimeline(int postId) {
    if (Get.isRegistered<VendorController>()) {
      VendorController businessController = Get.find<VendorController>();
      try {
        int? index =
            businessController.timelinePosts?.indexWhere((element) => element.id == postId);
        if (index != null && index != -1) {
          businessController.timelinePosts?[index].sharesCount =
              (businessController.timelinePosts?[index].sharesCount ?? 0) + 1;
        }
      } catch (e) {
        log("exception in liking a business post${e.toString()}");
      }
      businessController.update();
    }
  }

  ///un like post effect for business timeline
  ///
  unlikePostEffectForBusinessTimeline(int postId) {
    if (Get.isRegistered<VendorController>()) {
      try {
        VendorController businessController = Get.find<VendorController>();
        int? index =
            businessController.timelinePosts?.indexWhere((element) => element.id == postId);
        if (index != null && index != -1) {
          businessController.timelinePosts?[index].likesCount =
              (businessController.timelinePosts?[index].likesCount ?? 0) - 1;
          businessController.timelinePosts?[index].isLiked = false;
        }
        businessController.update();
      } catch (e) {
        log("exception in unliking a business post${e.toString()}");
      }
    }
  }

  ///share post effect for party and organization timeline
  ///
  sharePostEffectForUserTimeline(int postId) {
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      ProfileViewController profileViewController = Get.find<ProfileViewController>();
      int? index = profileViewController.userProfileDetailsList.last.timelineListing
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        profileViewController.userProfileDetailsList.last.timelineListing?[index].likesCount =
            (profileViewController.userProfileDetailsList.last.timelineListing?[index].likesCount ??
                    0) +
                1;
      }
      profileViewController.update();
    }
  }

  ///share post effect on post details screen
  ///
  sharePostEffectOnPostDetails(int postId) {
    if (Get.isRegistered<MediaPreviewController>() &&
        Get.find<MediaPreviewController>().postDetailsListing.isNotEmpty) {
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      int? index =
          mediaPreviewController.postDetailsListing.indexWhere((element) => element.id == postId);
      if (index != -1) {
        mediaPreviewController.postDetailsListing[index].sharesCount =
            (mediaPreviewController.postDetailsListing[index].sharesCount ?? 0) + 1;
      }
      mediaPreviewController.update();
    }
  }

  ///share post effect for post search
  ///
  sharePostEffectForSearch(int postId) {
    if (Get.isRegistered<DiscoverSearchController>()) {
      DiscoverSearchController discoverController = Get.find<DiscoverSearchController>();
      int? index = discoverController.discoverSearchModel?.searchedPosts
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        discoverController.discoverSearchModel?.searchedPosts?[index].sharesCount =
            (discoverController.discoverSearchModel?.searchedPosts?[index].sharesCount ?? 0) + 1;
      }
      discoverController.update();
    }
  }
}
