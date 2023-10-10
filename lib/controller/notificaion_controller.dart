import 'dart:developer';
import 'dart:io';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_notification_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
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
  List<GlobalNotificationModel>? notifications;

  @override
  onInit() {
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

  clearAllFilter() {
    selectedNotificationFilter.value = "";
    selectedSortFilter.value = "";
    update();
  }

  ///api functions to interact with server
  ///
  ///

  ///get notifications listing api function
  ///
  getNotificationsListingRequest({bool updatePage = false}) async {
    try {
      if (updatePage == true) {
        notificationsPagination.currentPage =
            notificationsPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel =
          await NotificationsRepository().getNotificationsListingRepo(
              params: ApiHelper.getQueryParamsWithCustomPage(
                  notificationsPagination.currentPage!,
                  perPage: 15));
      if (generalResponseModel?.status?.success == true) {
        if (notificationsPagination.currentPage != 1) {
          notifications?.addAll(List<GlobalNotificationModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalNotificationModel.fromJson(e))).toList());
        } else {
          notifications = List<GlobalNotificationModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalNotificationModel.fromJson(e))).toList();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          notificationsPagination =
              generalResponseModel!.globalPaginationModel!;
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
      GeneralResponseModel? generalResponseModel =
          await NotificationsRepository().saveUserDeviceInfoRepo(
              userId, androidDeviceInfo, iosDeviceInfo, fcmToken);
      if (generalResponseModel?.status?.success == true) {
        log("user device info saved successfully");
      }
    } catch (e) {
      log("exception in save user info request: ${e.toString()}");
    }
  }
}
