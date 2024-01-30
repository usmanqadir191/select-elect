import 'dart:developer';
import 'dart:io';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/comments_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/controller/order_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_notification_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/local_notification_filter.dart';
import 'package:select_elect/repositories/notifications_repository.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class NotificationController extends GetxController implements GetxService {
  RxString selectedNotificationFilter = "".obs;
  RxString selectedSortFilter = "".obs;

  ///global parameters or objects to hold data that
  ///we are getting from server
  ///
  GlobalPaginationModel notificationsPagination = GlobalPaginationModel();
  ScrollController notificationsScrollController = ScrollController();
  List<GlobalNotificationModel>? notifications;
  GlobalNotificationModel? myNotificationModel;
  Rx<LocalNotificationFilter> localNotificationFilter = LocalNotificationFilter().obs;
  bool isLoadingData = false;

  @override
  onInit() {
    addListenerToNotificationsScrolling();
    getNotificationsListingRequest(updatePage: false);
    super.onInit();
  }

  updateSelectSortFilter(String value) {
    selectedSortFilter.value = value;
    update();
  }

  updateSelectedNotificationFilter(String value) {
    selectedNotificationFilter.value = value;
    update();
  }

  ///adding scrolling listener to notifications listing
  ///listing scroll controller
  ///
  addListenerToNotificationsScrolling() {
    notificationsScrollController.addListener(() {
      if (notificationsScrollController.position.maxScrollExtent ==
          notificationsScrollController.position.pixels) {
        if (notificationsPagination.currentPage! < notificationsPagination.lastPage!) {
          getNotificationsListingRequest(updatePage: true);
        }
      }
    });
  }

  getSingleNotificationDetail(GlobalNotificationModel model) {
    myNotificationModel = model;
    update();
  }

  ///api functions to interact with server
  ///
  ///

  ///get notifications listing api function
  ///
  getNotificationsListingRequest({
    bool updatePage = false,
  }) async {
    try {
      if (updatePage == true) {
        isLoadingData = showLoadingOnGettingMoreData(updatePage);
        update();
      }
      GeneralResponseModel? generalResponseModel =
          await NotificationsRepository().getNotificationsListingRepo(
              params: ApiHelper.queryParamForNotification(
        updatePage ? notificationsPagination.currentPage! + 1 : 1,
        perPage: 15,
        unread: localNotificationFilter.value.unread,
        entityId: localNotificationFilter.value.entityId,
        entityName: localNotificationFilter.value.entityName,
      ));
      if (generalResponseModel?.status?.success == true) {
        if (notificationsPagination.currentPage != 1) {
          notifications?.addAll(List<GlobalNotificationModel>.from(
              generalResponseModel?.data.map((e) => GlobalNotificationModel.fromJson(e))).toList());
          update();
        } else {
          notifications = List<GlobalNotificationModel>.from(
              generalResponseModel?.data.map((e) => GlobalNotificationModel.fromJson(e))).toList();
          update();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          notificationsPagination = generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get notifications listing => ${e.toString()}");
    }
    isLoadingData = false;
    notifications ??= [];
    update();
  }

  ///save user device info into db request
  ///
  saveUserDeviceInfoRequest(int userId, String fcmToken) async {
    IosDeviceInfo? iosDeviceInfo;
    AndroidDeviceInfo? androidDeviceInfo;
    try {
      if (Platform.isIOS) {
        iosDeviceInfo = await getIOSDeviceInfo();
      } else {
        androidDeviceInfo = await getAndroidDeviceInfo();
      }
      GeneralResponseModel? generalResponseModel = await NotificationsRepository()
          .saveUserDeviceInfoRepo(userId, androidDeviceInfo, iosDeviceInfo, fcmToken);
      if (generalResponseModel?.status?.success == true) {
        log("user device info saved successfully");
      }
    } catch (e) {
      log("exception in save user info request: ${e.toString()}");
    }
  }

  ///function to mark as read a single or all notifications as read
  ///
  markAsReadNotificationsRequest(int? notificationId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await NotificationsRepository().markAsReadOneOrAllRepo(notificationId, "read");
      if (generalResponseModel?.status?.success == true) {
        update();
        updateNotificationsStatusToRead(notificationId);
      }
    } catch (e) {
      log("exception in mark as read notifications request: ${e.toString()}");
    }
    Util.dismiss();
    update();
  }

  ///function to mark as unread a single or all notifications as read
  ///
  markAsUnreadNotificationsRequest(int? notificationId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await NotificationsRepository().markAllAsUnReadRepo(notificationId, "unread");
      if (generalResponseModel?.status?.success == true) {
        ///TODO of mark as unread success request
        updateNotificationsStatusToUnRead(notificationId);
      }
    } catch (e) {
      log("exception in mark as unread notifications request: ${e.toString()}");
    }
    Util.dismiss();
    update();
  }

  ///update single or all notifications status to read
  ///
  updateNotificationsStatusToRead(int? id) {
    notifications ??= [];
    if (id != null) {
      int index = notifications!.indexWhere((notification) => notification.id == id);
      if (index != -1) {
        notifications![index].status = NotificationStatuses.read.name;
        update();
      }
    } else {
      for (var notification in notifications!) {
        notification.status = NotificationStatuses.read.name;
      }
      update();
    }
  }

  ///update single or all notifications status to read
  ///
  updateNotificationsStatusToUnRead(int? id) {
    notifications ??= [];
    if (id != null) {
      int index = notifications!.indexWhere((notification) => notification.id == id);
      if (index != -1) {
        notifications![index].status = NotificationStatuses.unread.name;
        update();
      }
    } else {
      notifications!.every((element) {
        element.status = NotificationStatuses.unread.name;
        return true;
      });
      update();
    }
  }

/*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//--------------------------Notification Routing--------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  routeNotificationBasesOnType() async {
    if (myNotificationModel != null) {
      ///comment on your post navigation--------->>>>>
      if (myNotificationModel?.resourceName == "CommentResource") {
        Get.put(MediaPreviewController());
        if (Get.isRegistered<MediaPreviewController>()) {
          await Get.find<MediaPreviewController>()
              .getPostDetailsRequest(myNotificationModel!.modelId!);
          if (Get.find<MediaPreviewController>().globalTimelineModel != null) {
            routeToCommentScreen(Get.find<MediaPreviewController>().globalTimelineModel);
          }
        }
      }

      ///comment Like navigation--------->>>>>
      if (myNotificationModel!.title!.contains("liked your comment")) {
        Get.put(MediaPreviewController());
        if (Get.isRegistered<MediaPreviewController>()) {
          await Get.find<MediaPreviewController>()
              .getPostDetailsRequest(myNotificationModel!.entityId!);
          if (Get.find<MediaPreviewController>().globalTimelineModel != null) {
            routeToCommentScreen(Get.find<MediaPreviewController>().globalTimelineModel);
          }
        }
      }

      ///post like Navigation---->
      if (myNotificationModel!.title!.contains("Liked your Post")) {
        ///Todo :- need discuss design
        goToPostLikeScreen(myNotificationModel!.modelId!);
      }

      ///post re-share navigation--->

      ///User profile Follow navigation--------->>>>>
      if (myNotificationModel?.resourceName == "UserResource") {
        if (myNotificationModel!.title!.contains("followed you")) {
          routeToOtherUserProfile(myNotificationModel!.modelId!);
        }
      }

      ///Pages Follow navigation--------->>>>>
      if (myNotificationModel!.title!.contains("followed") &&
          myNotificationModel?.entityName == PageTypeEnums.Politician.name) {
        routeToOtherUserProfile(myNotificationModel!.modelId!);
      } else if (myNotificationModel!.title!.contains("followed") &&
          myNotificationModel?.entityName == PageTypeEnums.Organization.name) {
        routeToOtherUserProfile(myNotificationModel!.modelId!);
      } else if (myNotificationModel!.title!.contains("followed") &&
          myNotificationModel?.entityName ==
              PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
        routeToOtherUserProfile(myNotificationModel!.modelId!);
      } else if (myNotificationModel!.title!.contains("followed") &&
          myNotificationModel?.entityName == PageTypeEnums.Business.name) {
        routeToOtherUserProfile(myNotificationModel!.modelId!);
      } else {}

      ///Volunteer Request Navigation---->
      if (myNotificationModel!.title!.contains("sent a volunteer request")) {
        log('Volunteer request');
        goToVolunteerDetailScreen(myNotificationModel?.entityId.toString() ?? "",
            myNotificationModel?.volunteerId.toString() ?? "");
      }

      ///Like-Page navigation--------->>>>>
      if (myNotificationModel!.modelName == "Like" &&
          myNotificationModel!.description == "Page Liked") {
        routeToOtherUserProfile(myNotificationModel!.entityId!);
      }

      ///Order Detail Navigation----->>>
      if (myNotificationModel!.modelName == "Order" &&
          myNotificationModel!.resourceName == "OrderResource") {
        log("GoTOOrderDetail");
        goToOrderDetailScreen(myNotificationModel!.modelId!);
      }

      /// Member Page - request accept/ decline
      if (myNotificationModel!.title!.contains("member request")) {
        if (myNotificationModel!.entityName ==
            PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
          goToMemberRequestScreen(true, myNotificationModel!.entityId!);
        } else {
          goToMemberRequestScreen(false, myNotificationModel!.entityId!);
        }
      }

      ///Event invites - Navigation
      if (myNotificationModel!.entityName == "Event" &&
          myNotificationModel!.title!.contains("sent an invitation")) {
        goToEventDetailScreen(myNotificationModel!.entityId!);
      }

      ///Meeting invites - Navigation
      if (myNotificationModel!.entityName == "Meeting") {
        goToMeetingDetailScreen(myNotificationModel!.entityId!);
      }

      ///endorsement
      if (myNotificationModel!.description == "New Endorsement") {
        routeToOtherUserProfile(myNotificationModel!.entityId!);
      }
    }
  }

  ///route to comment screen
  routeToCommentScreen(GlobalTimelineModel? model) {
    Get.put(CommentsController());
    Get.find<CommentsController>().goToCommentsScreen(model!);
  }

  ///Go to User Profile screen
  routeToUserProfile() {
    Get.put(ProfileViewController());
    Get.find<ProfileViewController>()
        .goToUserDetailsScreen(Get.find<UserController>().userModel.value.id!, isPublicView: false);
  }

  routeToOtherUserProfile(int userId) {
    Get.put(ProfileViewController());
    Get.find<ProfileViewController>().goToUserDetailsScreen(userId, isPublicView: true);
  }

  ///follow politician - endorse politician
  routeToPoliticianProfile(int politicianId) {
    Get.put(PoliticianController(isPrivateView: true.obs));
    Get.find<PoliticianController>().goToMyPoliticianDetailScreen(false, politicianId);
  }

  ///route to Org - follow
  routeToOrganizationProfile(int orgId) {
    Get.put(PartyController(isParty: false.obs));
    Get.find<PartyController>().isPublic.value = false;
    Get.find<PartyController>().update();
    Get.find<PartyController>().getOrganizationDetailRequest(orgId, isPrivate: true);
    Get.toNamed(routeViewPartyScreen, arguments: true)!.then((value) {
      Get.delete<PartyController>();
    });
    Get.find<PartyController>().updateIsParty(false);
  }

  ///route to Party-follow
  routeToPartyProfile(int partyId) {
    Get.put(PartyController(isParty: true.obs));
    Get.find<PartyController>().isPublic.value = false;
    Get.find<PartyController>().update();
    Get.find<PartyController>().getPartyDetailRequest(partyId, isPrivate: true);
    Get.toNamed(routeViewPartyScreen, arguments: true)!.then((value) {
      Get.delete<PartyController>();
    });
    Get.find<PartyController>().updateIsParty(true);
  }

  ///route to business- follow
  routeToBusinessProfile(int businessId) {
    Get.put(VendorController());
    Get.find<VendorController>().getVendorOrBusinessDetailRequest(businessId);
    Get.toNamed(routeViewVendor, arguments: true)!.then((value) {
      Get.delete<VendorController>();
    });
  }

  ///Go to Comment Screen
  goToCommentScreen(int commentId) async {
    Get.put(MediaPreviewController());
    if (Get.isRegistered<MediaPreviewController>()) {
      await Get.find<MediaPreviewController>().getPostDetailsRequest(commentId);
      if (Get.find<MediaPreviewController>().globalTimelineModel != null) {
        routeToCommentScreen(Get.find<MediaPreviewController>().globalTimelineModel);
      }
    }
  }

  ///Go to Volunteer Screen
  goToVolunteerDetailScreen(String pageId, String userId) {
    Get.put(CommonApiController());
    Get.find<CommonApiController>().getSingleVolunteerRequest(pageId, userId);
  }

  ///Go to Order detail Screen
  goToOrderDetailScreen(int orderId) {
    Get.put(OrderController(isPrivate: false.obs));
    Get.find<OrderController>().getOrderDetailRequest(orderId);
    Get.toNamed(routeOrderDetails, arguments: true)!.then((value) {
      Get.delete<OrderController>();
    });
  }

  ///Go to Member request screen
  goToMemberRequestScreen(bool isParty, int id) {
    Get.put(PartyController(isParty: isParty == true ? true.obs : false.obs));
    if (isParty == true) {
      Get.find<PartyController>()
          .getPartyDetailRequest(id, isPrivate: false, getOtherDetails: false);
    } else {
      Get.find<PartyController>()
          .getOrganizationDetailRequest(id, isPrivate: false, getOtherDetails: false);
    }
    Future.delayed(const Duration(milliseconds: 500), () {
      Get.toNamed(routeAddNewMemberInvitation)!.then((value) {
        if (Get.previousRoute == routeNotificationScreen) {
          Get.delete<PartyController>();
        }
      });
    });
  }

  /// Go to Event Detail Screen
  goToEventDetailScreen(int eventId) async {
    Get.put(EventController());
    GeneralResponseModel? model = await Get.find<EventController>().getEventDetails(eventId, null);
    if (model != null && model.data != null) {
      Get.find<EventController>()
          .goToEventDetail(GlobalEventModel.fromJson(model.data).userId!, eventId);
    }
  }

  ///Go to meeting detail screen
  goToMeetingDetailScreen(int meetingId) {
    Get.put(MeetingController(false.obs));
    Get.find<MeetingController>().getMeetingDetails(meetingId);
    Get.toNamed(routeMeetingDetail)!.then((value) {
      if (Get.currentRoute == routeMeetingDetail ||
          Get.currentRoute == routeMeetingScreen ||
          Get.currentRoute == routeGeneralMeeting) {
      } else {
        Get.delete<MeetingController>();
      }
    });
  }

  ///Post like
  goToPostLikeScreen(int postId, {TimelineTypeEnums? timelineTypeEnums}) {
    Get.put(MediaPreviewController());
    Get.put(CommentsController());
    Get.find<MediaPreviewController>().updateGlobalTimelineModelForNotification(
        postId, timelineTypeEnums ?? TimelineTypeEnums.Newsfeed,
        fromSinglePostRoute: true);
    Get.find<MediaPreviewController>().update();
  }

  ////
  checkIfAnyNotificationFilterSelected() {
    if (localNotificationFilter.value.unread != null ||
        (localNotificationFilter.value.entityId != null &&
            localNotificationFilter.value.entityName != null)) {
      return true;
    } else {
      return false;
    }
  }

  clearNotificationFilters() {
    selectedNotificationFilter.value = "";
    selectedSortFilter.value = "";
    localNotificationFilter.value = LocalNotificationFilter();
    update();
  }
}
