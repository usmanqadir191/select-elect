import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';

class PostLikeUnlikeMaintainFunctions {
  ///like post reflection for all type of timelines
  ///
  likePostReflectionForAllTypeOfTimelines(int postId) {
    likePostEffectForPoliticianTimeline(postId);
    likePostEffectForPartyOrgaTimeline(postId);
    likePostEffectForBusinessTimeline(postId);
    likePostEffectForUserTimeline(postId);
    likePostEffectForSearch(postId);
    likePostEffectOnPostDetails(postId);
    likePostEffectOnSinglePostDetails(postId);
  }

  ///unlike post reflection for all type of timelines
  ///
  unlikePostReflectionForAllTypeOfTimelines(int postId) {
    unlikePostEffectForPoliticianTimeline(postId);
    unlikePostEffectForPartyOrgaTimeline(postId);
    unlikePostEffectForBusinessTimeline(postId);
    unlikePostEffectForUserTimeline(postId);
    unlikePostEffectForSearch(postId);
    unlikePostEffectOnPostDetails(postId);
    unlikePostEffectOnSinglePostDetails(postId);
  }

  ///like post effect for party and organization timeline
  ///
  likePostEffectForPartyOrgaTimeline(int postId) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      int? index = partyController.timelineListing?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        partyController.timelineListing?[index].likesCount =
            (partyController.timelineListing?[index].likesCount ?? 0) + 1;
        partyController.timelineListing?[index].isLiked = true;
      }
      partyController.update();
    }
  }

  ///like post effect for business timeline
  ///
  likePostEffectForBusinessTimeline(int postId) {
    if (Get.isRegistered<VendorController>()) {
      VendorController businessController = Get.find<VendorController>();
      try {
        int? index =
            businessController.timelinePosts?.indexWhere((element) => element.id == postId);
        if (index != null && index != -1) {
          businessController.timelinePosts?[index].likesCount =
              (businessController.timelinePosts?[index].likesCount ?? 0) + 1;
          businessController.timelinePosts?[index].isLiked = true;
        }
      } catch (e) {
        log("exception in liking a business post${e.toString()}");
      }
      businessController.update();
    }
  }

  ///un like post effect for party and organization timeline
  ///
  unlikePostEffectForPartyOrgaTimeline(int postId) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      int? index = partyController.timelineListing?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        partyController.timelineListing?[index].likesCount =
            (partyController.timelineListing?[index].likesCount ?? 0) - 1;
        partyController.timelineListing?[index].isLiked = false;
      }
      partyController.update();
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

  ///like post effect for party and organization timeline
  ///
  likePostEffectForUserTimeline(int postId) {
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
        profileViewController.userProfileDetailsList.last.timelineListing?[index].isLiked = true;
      }
      profileViewController.update();
    }
  }

  ///like post effect on post details screen
  ///
  likePostEffectOnPostDetails(int postId) {
    if (Get.isRegistered<MediaPreviewController>() &&
        Get.find<MediaPreviewController>().postDetailsListing.isNotEmpty) {
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      int? index =
          mediaPreviewController.postDetailsListing.indexWhere((element) => element.id == postId);
      if (index != -1) {
        mediaPreviewController.postDetailsListing[index].likesCount =
            (mediaPreviewController.postDetailsListing[index].likesCount ?? 0) + 1;
        mediaPreviewController.postDetailsListing[index].isLiked = true;
      }
      mediaPreviewController.update();
    }
  }

  ///like post effect on single post details screen
  ///
  likePostEffectOnSinglePostDetails(int postId) {
    if (Get.isRegistered<MediaPreviewController>() &&
        Get.find<MediaPreviewController>().globalTimelineModel != null &&
        Get.find<MediaPreviewController>().globalTimelineModel?.id == postId) {
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      mediaPreviewController.globalTimelineModel?.likesCount =
          (mediaPreviewController.globalTimelineModel?.likesCount ?? 0) + 1;
      mediaPreviewController.globalTimelineModel?.isLiked = true;
      mediaPreviewController.update();
    }
  }

  ///like post effect on post details screen
  ///
  unlikePostEffectOnPostDetails(int postId) {
    log("in post details");
    if (Get.isRegistered<MediaPreviewController>() &&
        Get.find<MediaPreviewController>().postDetailsListing.isNotEmpty) {
      log("in if");
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      int? index =
          mediaPreviewController.postDetailsListing.indexWhere((element) => element.id == postId);
      if (index != -1) {
        log("in inner if => $index");
        mediaPreviewController.postDetailsListing[index].likesCount =
            (mediaPreviewController.postDetailsListing[index].likesCount ?? 0) - 1;
        mediaPreviewController.postDetailsListing[index].isLiked = false;
        mediaPreviewController.update();
        mediaPreviewController.update();
      }
    }
  }

  ///unlike post effect on single post details screen
  ///
  unlikePostEffectOnSinglePostDetails(int postId) {
    if (Get.isRegistered<MediaPreviewController>() &&
        Get.find<MediaPreviewController>().globalTimelineModel != null &&
        Get.find<MediaPreviewController>().globalTimelineModel?.id == postId) {
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      mediaPreviewController.globalTimelineModel?.likesCount =
          (mediaPreviewController.globalTimelineModel?.likesCount ?? 0) - 1;
      mediaPreviewController.globalTimelineModel?.isLiked = false;
      mediaPreviewController.update();
    }
  }

  ///like post effect for post search
  ///
  likePostEffectForSearch(int postId) {
    if (Get.isRegistered<DiscoverSearchController>()) {
      DiscoverSearchController discoverController = Get.find<DiscoverSearchController>();
      int? index = discoverController.discoverSearchModel?.searchedPosts
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        discoverController.discoverSearchModel?.searchedPosts?[index].likesCount =
            (discoverController.discoverSearchModel?.searchedPosts?[index].likesCount ?? 0) + 1;
        discoverController.discoverSearchModel?.searchedPosts?[index].isLiked = true;
      }
      discoverController.update();
    }
  }

  ///like post effect for post search
  ///
  unlikePostEffectForSearch(int postId) {
    if (Get.isRegistered<DiscoverSearchController>()) {
      DiscoverSearchController discoverController = Get.find<DiscoverSearchController>();
      int? index = discoverController.discoverSearchModel?.searchedPosts
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        discoverController.discoverSearchModel?.searchedPosts?[index].likesCount =
            (discoverController.discoverSearchModel?.searchedPosts?[index].likesCount ?? 0) - 1;
        discoverController.discoverSearchModel?.searchedPosts?[index].isLiked = false;
      }
      discoverController.update();
    }
  }

  ///un like post effect for user's timeline
  ///
  unlikePostEffectForUserTimeline(int postId) {
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      ProfileViewController profileViewController = Get.find<ProfileViewController>();
      int? index = profileViewController.userProfileDetailsList.last.timelineListing
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        profileViewController.userProfileDetailsList.last.timelineListing?[index].likesCount =
            (profileViewController.userProfileDetailsList.last.timelineListing?[index].likesCount ??
                    0) -
                1;
        profileViewController.userProfileDetailsList.last.timelineListing?[index].isLiked = false;
      }
      profileViewController.update();
    }
  }

  ///like post effect for politician's timeline
  ///
  likePostEffectForPoliticianTimeline(int postId) {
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

  ///un like post effect for politicians timeline
  ///
  unlikePostEffectForPoliticianTimeline(int postId) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      int? index = politicianController.politicianDetailList.last.timelineListing
          ?.indexWhere((element) => element.id == postId);
      if (index != null && index != -1) {
        politicianController.politicianDetailList.last.timelineListing?[index].likesCount =
            (politicianController.politicianDetailList.last.timelineListing?[index].likesCount ??
                    0) -
                1;
        politicianController.politicianDetailList.last.timelineListing?[index].isLiked = false;
      }
      politicianController.update();
    }
  }
}
