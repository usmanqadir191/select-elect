import 'dart:developer';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class NotificationsRepository extends ApiHelper {
  ///function to get notifications listing
  ///
  Future<GeneralResponseModel?>? getNotificationsListingRepo(String pageType,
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
  Future<GeneralResponseModel?>? markAsReadOneOrAll(int? id,
      {Map<String, dynamic>? params}) async {
    try {
      dynamic resultData = await super.get(
          "markAsReadNotifications",
          id == null
              ? super.getApiUrls()[markAsReadNotification]!
              : Uri.parse("${super.getApiUrls()[markAsReadNotification]!}$id"),
          super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in mark as read notifications api repo => ${e.toString()}");
      return null;
    }
  }
}
