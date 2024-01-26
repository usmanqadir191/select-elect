import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/local/create_post_model.dart';

class PostSynchronizationController extends GetxController implements GetxService {
  postUpdateChangeEffect(
      CreatePostModel post, TimelineTypeEnums timelineTypeEnum, newPrivacyLevel, dynamic data) {
    if (timelineTypeEnum == TimelineTypeEnums.PoliticianTimeline) {
      postUpdateEffectOnPoliticianTimeline(
          post, newPrivacyLevel, GlobalTimelineModel.fromJson(data));
    } else if (timelineTypeEnum == TimelineTypeEnums.PartyTimeline) {
      postUpdateEffectOnPartyOrgaTimeline(
          post, newPrivacyLevel, GlobalTimelineModel.fromJson(data));
    } else if (timelineTypeEnum == TimelineTypeEnums.UserTimeline) {
      postUpdateEffectOnUserTimeline(post, newPrivacyLevel, GlobalTimelineModel.fromJson(data));
    } else if (timelineTypeEnum == TimelineTypeEnums.BusinessTimeline) {
      postUpdateEffectOnBusinessTimeline(post, newPrivacyLevel, GlobalTimelineModel.fromJson(data));
    } else if (timelineTypeEnum == TimelineTypeEnums.EventTimeline) {
      postUpdateEffectOnEventTimeline(post, newPrivacyLevel, GlobalTimelineModel.fromJson(data));
    } else if (timelineTypeEnum == TimelineTypeEnums.IssueTimeline) {
      postUpdateEffectOnIssueTimeline(post, newPrivacyLevel, GlobalTimelineModel.fromJson(data));
    }
    postUpdateEffectOnNewsFeedPosts(post, newPrivacyLevel, GlobalTimelineModel.fromJson(data));
    postUpdateEffectOnSinglePostDetails(post, newPrivacyLevel, GlobalTimelineModel.fromJson(data));
  }

  ///privacy updation effect on newsfeed's posts
  ///
  postUpdateEffectOnNewsFeedPosts(
      CreatePostModel post, newPrivacyLevel, GlobalTimelineModel updatedPost) {
    log("in news feed privacy updation function");
    if (Get.isRegistered<HomeController>()) {
      HomeController homeController = Get.find<HomeController>();
      int? newsFeedIndex =
          homeController.newsFeedListing?.indexWhere((element) => element.id == post.id);
      if (newsFeedIndex != null && newsFeedIndex != -1) {
        homeController.newsFeedListing?.removeAt(newsFeedIndex);
        homeController.newsFeedListing?.insert(newsFeedIndex, updatedPost);
      }
    }
  }

  ///privacy update effect on newsfeed's posts
  ///
  postUpdateEffectOnSinglePostDetails(
      CreatePostModel post, newPrivacyLevel, GlobalTimelineModel updatedPost) {
    if (Get.isRegistered<MediaPreviewController>()) {
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      if (mediaPreviewController.globalTimelineModel != null &&
          mediaPreviewController.globalTimelineModel?.id == post.id) {
        mediaPreviewController.globalTimelineModel = updatedPost;
      }
    }
  }

  /// updation effect on politician's timeline
  ///
  postUpdateEffectOnPoliticianTimeline(
      CreatePostModel post, newPrivacyLevel, GlobalTimelineModel updatedPost) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      int? timelineIndex = politicianController.politicianDetailList.last.timelineListing
          ?.indexWhere((element) => element.id == post.id);
      if (timelineIndex != null && timelineIndex != -1) {
        politicianController.politicianDetailList.last.timelineListing?.removeAt(timelineIndex);
        politicianController.politicianDetailList.last.timelineListing
            ?.insert(timelineIndex, updatedPost);
      }
      politicianController.update();
    }
  }

  /// updation effect on Party's or organization's timeline
  ///
  postUpdateEffectOnPartyOrgaTimeline(
      CreatePostModel post, newPrivacyLevel, GlobalTimelineModel updatedPost) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      int? timelineIndex =
          partyController.timelineListing?.indexWhere((element) => element.id == post.id);
      if (timelineIndex != null && timelineIndex != -1) {
        partyController.timelineListing?.removeAt(timelineIndex);
        partyController.timelineListing?.insert(timelineIndex, updatedPost);
      }
      int? myTimelineIndex =
          partyController.myTimelineListing?.indexWhere((element) => element.id == post.id);
      if (myTimelineIndex != null && myTimelineIndex != -1) {
        partyController.myTimelineListing?.removeAt(myTimelineIndex);
        partyController.myTimelineListing?.insert(myTimelineIndex, updatedPost);
      }
      partyController.update();
    }
  }

  /// updation effect on Business's timeline
  ///
  postUpdateEffectOnBusinessTimeline(
      CreatePostModel post, newPrivacyLevel, GlobalTimelineModel updatedPost) {
    if (Get.isRegistered<VendorController>()) {
      VendorController businessController = Get.find<VendorController>();
      int? timelineIndex =
          businessController.timelinePosts?.indexWhere((element) => element.id == post.id);
      if (timelineIndex != null && timelineIndex != -1) {
        businessController.timelinePosts?.removeAt(timelineIndex);
        businessController.timelinePosts?.insert(timelineIndex, updatedPost);
      }
      int? myTimelineIndex =
          businessController.myTimelineListing?.indexWhere((element) => element.id == post.id);
      if (myTimelineIndex != null && myTimelineIndex != -1) {
        businessController.myTimelineListing?.removeAt(myTimelineIndex);
        businessController.myTimelineListing?.insert(myTimelineIndex, updatedPost);
      }
      businessController.update();
    }
  }

  /// updation effect on Event's timeline
  ///
  postUpdateEffectOnEventTimeline(
      CreatePostModel post, newPrivacyLevel, GlobalTimelineModel updatedPost) {
    if (Get.isRegistered<EventController>()) {
      EventController eventController = Get.find<EventController>();
      if (eventController.eventsDetails.isNotEmpty) {
        int? timelineIndex = eventController.eventsDetails.last.eventTimeline
            ?.indexWhere((element) => element.id == post.id);
        if (timelineIndex != null && timelineIndex != -1) {
          eventController.eventsDetails.last.eventTimeline?.removeAt(timelineIndex);
          eventController.eventsDetails.last.eventTimeline?.insert(timelineIndex, updatedPost);
        }
      }
      eventController.update();
    }
  }

  /// updation effect on Issue's timeline
  ///
  postUpdateEffectOnIssueTimeline(
      CreatePostModel post, newPrivacyLevel, GlobalTimelineModel updatedPost) {
    if (Get.isRegistered<IssuesController>()) {
      IssuesController issuesController = Get.find<IssuesController>();
      if (issuesController.issueDetailsList.isNotEmpty) {
        int? timelineIndex = issuesController.issueDetailsList.last.issueTimeline
            ?.indexWhere((element) => element.id == post.id);
        if (timelineIndex != null && timelineIndex != -1) {
          issuesController.issueDetailsList.last.issueTimeline?.removeAt(timelineIndex);
          issuesController.issueDetailsList.last.issueTimeline?.insert(timelineIndex, updatedPost);
        }
      }
      issuesController.update();
    }
  }

  /// updation effect on user's timeline
  ///
  postUpdateEffectOnUserTimeline(
      CreatePostModel post, newPrivacyLevel, GlobalTimelineModel updatedPost) {
    if (Get.isRegistered<ProfileViewController>()) {
      ProfileViewController profileViewController = Get.find<ProfileViewController>();
      profileViewController.userProfileDetailsList.every((profile) {
        int? index = profile.timelineListing?.indexWhere((postData) => postData.id == post.id);
        if (index != null && index != -1) {
          profile.timelineListing?.removeAt(index);
          profile.timelineListing?.insert(index, updatedPost);
        }

        ///setting updated post media

        if (Get.find<ProfileViewController>()
                .userProfileDetailsList
                .last
                .mediaListing
                ?.isNotEmpty ??
            false) {
          Get.find<ProfileViewController>()
              .userProfileDetailsList
              .last
              .mediaListing
              ?.removeWhere((element) => element.mediaableId == post.id);
        }
        Get.find<ProfileViewController>().userProfileDetailsList.last.mediaListing ??= [];
        if (updatedPost.postMedia != null) {
          Get.find<ProfileViewController>()
              .userProfileDetailsList
              .last
              .mediaListing!
              .addAll(updatedPost.postMedia as Iterable<Medias>);
          profileViewController.update();
          return true;
        }
        return true;
      });
    }
  }

  ///comments turned on/off reflection for news and timelines
  ///
  postCommentsOnOffChangeEffect(int postId, TimelineTypeEnums timelineTypeEnum, int commentStatus) {
    if (timelineTypeEnum == TimelineTypeEnums.PoliticianTimeline) {
      postCommentsOnOffEffectOnPoliticianTimeline(postId, commentStatus);
    } else if (timelineTypeEnum == TimelineTypeEnums.PartyTimeline) {
      postCommentsOnOffEffectOnPartyOrgaTimeline(postId, commentStatus);
    } else if (timelineTypeEnum == TimelineTypeEnums.UserTimeline) {
      postCommentsOnOffEffectOnUserTimeline(postId, commentStatus);
    } else if (timelineTypeEnum == TimelineTypeEnums.BusinessTimeline) {
      postCommentsOnOffEffectOnBusinessTimeline(postId, commentStatus);
    } else if (timelineTypeEnum == TimelineTypeEnums.EventTimeline) {
      postCommentsOnOffEffectOnEventTimeline(postId, commentStatus);
    } else if (timelineTypeEnum == TimelineTypeEnums.IssueTimeline) {
      postCommentsOnOffEffectOnIssuesTimeline(postId, commentStatus);
    }
    postCommentsOnOffEffectOnNewsFeedPosts(postId, commentStatus);
    postCommentsOnOffEffectOnSinglePostDetails(postId, commentStatus);
  }

  ///privacy update effect on newsfeed's posts
  ///
  postCommentsOnOffEffectOnNewsFeedPosts(int postId, int commentStatus) {
    if (Get.isRegistered<HomeController>()) {
      HomeController homeController = Get.find<HomeController>();
      homeController.newsFeedListing?.where((element) => element.id == postId).every((e) {
        e.commentStatus = commentStatus;
        homeController.update();
        return true;
      });
    }
  }

  ///privacy update effect on single post details
  ///
  postCommentsOnOffEffectOnSinglePostDetails(int postId, int commentStatus) {
    if (Get.isRegistered<MediaPreviewController>()) {
      MediaPreviewController mediaPreviewController = Get.find<MediaPreviewController>();
      if (mediaPreviewController.globalTimelineModel != null &&
          mediaPreviewController.globalTimelineModel?.id == postId) {
        mediaPreviewController.globalTimelineModel?.commentStatus = commentStatus;
        mediaPreviewController.update();
        return true;
      }
    }
  }

  ///comments on/off update effect on politician's timeline
  ///
  postCommentsOnOffEffectOnPoliticianTimeline(int postId, int commentStatus) {
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      politicianController.politicianDetailList.last.timelineListing
          ?.where((element) => element.id == postId)
          .every((e) {
        e.commentStatus = commentStatus;
        politicianController.update();
        return true;
      });
      politicianController.politicianDetailList.last.timelineListing
          ?.where((element) => element.id == postId)
          .every((e) {
        e.commentStatus = commentStatus;
        politicianController.update();
        return true;
      });
    }
  }

  ///comments on/off update effect on Party's or organization's timeline
  ///
  postCommentsOnOffEffectOnPartyOrgaTimeline(int postId, int commentStatus) {
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      partyController.timelineListing?.where((element) => element.id == postId).every((e) {
        e.commentStatus = commentStatus;
        partyController.update();
        return true;
      });
      partyController.myTimelineListing?.where((element) => element.id == postId).every((e) {
        e.commentStatus = commentStatus;
        partyController.update();
        return true;
      });
    }
  }

  ///comments on/off update effect on Business's timeline
  ///
  postCommentsOnOffEffectOnBusinessTimeline(int postId, int commentStatus) {
    if (Get.isRegistered<VendorController>()) {
      VendorController businessController = Get.find<VendorController>();
      businessController.timelinePosts?.where((element) => element.id == postId).every((e) {
        e.commentStatus = commentStatus;
        businessController.update();
        return true;
      });
      businessController.myTimelineListing?.where((element) => element.id == postId).every((e) {
        e.commentStatus = commentStatus;
        businessController.update();
        return true;
      });
    }
  }

  ///comments on/off update effect on event's timeline
  ///
  postCommentsOnOffEffectOnEventTimeline(int postId, int commentStatus) {
    if (Get.isRegistered<EventController>()) {
      EventController eventController = Get.find<EventController>();
      eventController.eventsDetails.last.eventTimeline
          ?.where((postData) => postData.id == postId)
          .every((innerLevelPost) {
        innerLevelPost.commentStatus = commentStatus;
        eventController.update();
        return true;
      });
    }
  }

  ///comments on/off update effect on user's timeline
  ///
  postCommentsOnOffEffectOnUserTimeline(int postId, int commentStatus) {
    if (Get.isRegistered<ProfileViewController>()) {
      ProfileViewController profileViewController = Get.find<ProfileViewController>();
      profileViewController.userProfileDetailsList.every((profile) {
        profile.timelineListing?.where((postData) => postData.id == postId).every((innerLevelPost) {
          innerLevelPost.commentStatus = commentStatus;
          profileViewController.update();
          return true;
        });
        return true;
      });
    }
  }

  ///comments turn on/off effect on issue's timeline
  postCommentsOnOffEffectOnIssuesTimeline(int postId, int commentStatus) {
    if (Get.isRegistered<IssuesController>()) {
      IssuesController issuesController = Get.find<IssuesController>();
      issuesController.issueDetailsList.last.issueTimeline
          ?.where((postData) => postData.id == postId)
          .every((innerLevelPost) {
        innerLevelPost.commentStatus = commentStatus;
        issuesController.update();

        return true;
      });
    }
  }
}
