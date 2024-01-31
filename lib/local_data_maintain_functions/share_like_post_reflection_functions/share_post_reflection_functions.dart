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
    sharePostEffectOnSinglePostDetails(postId);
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
        politicianController.politicianDetailList.last.timelineListing?[index].sharesCount =
            (politicianController.politicianDetailList.last.timelineListing?[index].sharesCount ??
                    0) +
                1;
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
        log("exception in sharing a business post${e.toString()}");
      }
      businessController.update();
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
        profileViewController.userProfileDetailsList.last.timelineListing?[index].sharesCount =
            (profileViewController
                        .userProfileDetailsList.last.timelineListing?[index].sharesCount ??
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

  ///share post effect on single post details screen which opens from notification
  ///
  sharePostEffectOnSinglePostDetails(int postId) {
    if (Get.isRegistered<MediaPreviewController>() &&
        Get.find<MediaPreviewController>().globalTimelineModel != null) {
      if (Get.find<MediaPreviewController>().globalTimelineModel?.id == postId) {
        MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
        mediaPreviewController.globalTimelineModel?.sharesCount =
            (mediaPreviewController.globalTimelineModel?.sharesCount ?? 0) + 1;
        mediaPreviewController.update();
      }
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
