import 'dart:developer';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:select_elect/helpers/api.dart';

class FCMNotifications extends ApiHelper {
  ///function to get fcm device token
  ///for device registration
  Future<String?> getFCMDeviceToken() async {
    try {
      final deviceToken = await FirebaseMessaging.instance.getToken();
      log("device token: ${deviceToken.toString()}");
      return deviceToken;
    } catch (e) {
      log("exception in getting token: ${e.toString()}");
      return null;
    }
  }
}
