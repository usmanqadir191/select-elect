import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/create_post_model.dart';

class PostSynchronizationController extends GetxController
    implements GetxService {
  postPrivacyChangeEffect(CreatePostModel post,
      TimelineTypeEnums timelineTypeEnum, newPrivacyLevel) {
    if (timelineTypeEnum == TimelineTypeEnums.PoliticianTimeline) {
      postPrivacyUpdateEffectOnPoliticianTimeline(post, newPrivacyLevel);
    } else if (timelineTypeEnum == TimelineTypeEnums.PartyTimeline) {
      postPrivacyUpdateEffectOnPartyOrgaTimeline(post, newPrivacyLevel);
    } else if (timelineTypeEnum == TimelineTypeEnums.UserTimeline) {
      postPrivacyUpdateEffectOnUserTimeline(post, newPrivacyLevel);
    } else if (timelineTypeEnum == TimelineTypeEnums.BusinessTimeline) {
      postPrivacyUpdateEffectOnBusinessTimeline(post, newPrivacyLevel);
    }
    postPrivacyUpdateEffectOnNewsFeedPosts(post, newPrivacyLevel);
  }

  ///privacy updation effect on newsfeed's posts
  ///
  postPrivacyUpdateEffectOnNewsFeedPosts(
      CreatePostModel post, newPrivacyLevel) {
    log("in news feed privacy updation function");
    if (Get.isRegistered<HomeController>()) {
      HomeController homeController = Get.find<HomeController>();
      homeController.newsFeedListing
          ?.where((element) => element.id == post.id)
          .every((e) {
        log("in every function");
        e.status = newPrivacyLevel;
        log("element privacy after updation => ${e.status}");
        log("new privacy level => ${newPrivacyLevel}");
        homeController.update();
        return true;
      });
    }
  }

  ///privacy updation effect on politician's timeline
  ///
  postPrivacyUpdateEffectOnPoliticianTimeline(
      CreatePostModel post, newPrivacyLevel) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController =
          Get.find<PoliticianController>();
      politicianController.timelineListing
          ?.where((element) => element.id == post.id)
          .every((e) {
        e.status = newPrivacyLevel;
        politicianController.update();
        return true;
      });
      politicianController.myTimelineListing
          ?.where((element) => element.id == post.id)
          .every((e) {
        e.status = newPrivacyLevel;
        politicianController.update();
        return true;
      });
    }
  }

  ///privacy updation effect on Party's or organization's timeline
  ///
  postPrivacyUpdateEffectOnPartyOrgaTimeline(
      CreatePostModel post, newPrivacyLevel) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.timelineListing
          ?.where((element) => element.id == post.id)
          .every((e) {
        e.status = newPrivacyLevel;
        partyController.update();
        return true;
      });
      partyController.myTimelineListing
          ?.where((element) => element.id == post.id)
          .every((e) {
        e.status = newPrivacyLevel;
        partyController.update();
        return true;
      });
    }
  }

  ///privacy updation effect on Business's timeline
  ///
  postPrivacyUpdateEffectOnBusinessTimeline(
      CreatePostModel post, newPrivacyLevel) {
    if (Get.isRegistered<VendorController>()) {
      ///TODO of vendor timeline post privacy change effect
      // VendorController vendorController = Get.find<
      //     VendorController>();
      // vendorController.timelineListing?.where((element) =>
      // element.id == post.id).every((e) {
      //   e.status = newPrivacyLevel;
      //   vendorController.update();
      //   return true;
      // });
      // vendorController.myTimelineListing?.where((element) =>
      // element.id == post.id).every((e) {
      //   e.status = newPrivacyLevel;
      //   vendorController.update();
      //   return true;
      // });
    }
  }

  ///privacy updation effect on user's timeline
  ///
  postPrivacyUpdateEffectOnUserTimeline(CreatePostModel post, newPrivacyLevel) {
    if (Get.isRegistered<ProfileViewController>()) {
      ProfileViewController profileViewController =
          Get.find<ProfileViewController>();
      profileViewController.userProfileDetailsList.every((profile) {
        profile.timelineListing
            ?.where((postData) => postData.id == post.id)
            .every((innerLevelPost) {
          innerLevelPost.status = newPrivacyLevel;
          profileViewController.update();
          return true;
        });
        return true;
      });
    }
  }
}
