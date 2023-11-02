import 'dart:developer';

import 'package:device_info_plus/device_info_plus.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class NotificationsRepository extends ApiHelper {
  ///function to get notifications listing
  ///
  Future<GeneralResponseModel?>? getNotificationsListingRepo(
      {Map<String, String>? params}) async {
    try {
      dynamic resultData = await super.get("notificationsListing",
          super.getApiUrls()[notificationsListing]!, super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in get notifications listing api repo => ${e.toString()}");
      return null;
    }
  }

  ///function to mark as read a single or all notifications list
  ///
  Future<GeneralResponseModel?>? markAsReadOneOrAllRepo(int? id,
      {Map<String, dynamic>? params}) async {
    try {
      dynamic resultData = await super.put(
          "markAsReadNotifications",
          id == null
              ? super.getApiUrls()[markAsReadNotification]!
              : Uri.parse("${super.getApiUrls()[markAsReadNotification]!}$id"),
          super.getAuthHeader(),
          {});
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in mark as read notifications api repo => ${e.toString()}");
      return null;
    }
  }

  ///function to mark as unread a single or all notifications list
  ///
  Future<GeneralResponseModel?>? markAllAsUnReadRepo(int? id,
      {Map<String, dynamic>? params}) async {
    try {
      dynamic resultData = await super.get(
          "markAsUnreadNotifications",
          id == null
              ? super.getApiUrls()[markAsUnreadNotification]!
              : Uri.parse(
                  "${super.getApiUrls()[markAsUnreadNotification]!}$id"),
          super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in mark as un read notifications api repo => ${e.toString()}");
      return null;
    }
  }

  ///function to save device info backend for notifications
  ///
  Future<GeneralResponseModel?>? saveUserDeviceInfoRepo(
      int? id,
      AndroidDeviceInfo? androidDeviceInfo,
      IosDeviceInfo? iosDeviceInfo,
      String deviceToken) async {
    try {
      dynamic resultData = await super.post(
          "saveDeviceInfo",
          super.getApiUrls()[saveUserDevice]!,
          super.getAuthHeader(), <String, dynamic>{
        "udid": androidDeviceInfo == null
            ? iosDeviceInfo?.identifierForVendor
            : androidDeviceInfo.id,
        "device_token": deviceToken,
        "type": androidDeviceInfo == null
            ? DeviceTypeEnums.ios.name
            : DeviceTypeEnums.android.name
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in save device info repo => ${e.toString()}");
      return null;
    }
  }
}
