import 'dart:developer';

import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/api.dart';

// TODO: Define the background message handler
Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  await Firebase.initializeApp();

  if (kDebugMode) {
    print("Handling a background message: ${message.messageId}");
    print('Message data: ${message.data}');
    print('Message notification: ${message.notification?.title}');
    print('Message notification: ${message.notification?.body}');
  }
}

foregroundMessageListener() {
  FirebaseMessaging.onMessage.listen((RemoteMessage message) {
    if (kDebugMode) {
      print('Handling a foreground message: ${message.messageId}');
      print('Message data: ${message.data}');
      print('Message notification: ${message.notification?.title}');
      print('Message notification: ${message.notification?.body}');
    }
  });
}

class FCMNotifications extends ApiHelper {
  ///function to ask for firebase notifications
  /// permission
  notificationsPermission() async {
    final messaging = FirebaseMessaging.instance;
    final settings = await messaging.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
    log(settings.authorizationStatus.toString());
    if (settings.authorizationStatus.name == "granted") {
      return true;
    } else {
      return false;
    }
  }

  ///function to get fcm device token
  ///for device registration
  Future<String?> getFCMDeviceToken() async {
    try {
      final deviceToken = await FirebaseMessaging.instance.getToken();
      print(deviceToken);
      // sendNotification(deviceToken!);
      return deviceToken;
    } catch (e) {
      print(e);
      return null;
    }
  }

  ///send FCM message from the app
  ///
  sendNotification(String deviceToken) async {
    final response = await super.post(
        "sendNotification", Uri.parse("https://fcm.googleapis.com/fcm/send"), {
      "Authorization":
          "key=AAAAXeC7Uec:APA91bHqXisxsQ8x32NsKpnFwJMTSiRSUuUVw9Qp-RcuP6aRSeaf9QBM29aUUTAROUkb6fijjyqRP_wk4Y5gv3JgFprE8GqG3G6iuUrtA2nWZgr1hBKL0G1lmlBnkujCnG3TiBJbLucl",
      "Content-Type": "application/json"
    }, {
      "to": deviceToken,
      "notification": {
        "body": "New Lesson Added 1",
        "title": "Lokesh",
        "mutable_content": true,
        "sound": "Tri-tone"
      }
    });
    print((response));
  }

  /// listen for fcm token changes
  ///
  functionToListenForFCMChanges() {
    FirebaseMessaging.instance.setAutoInitEnabled(true);
    FirebaseMessaging.instance.onTokenRefresh.first.then((value) {
      if (Get.isRegistered<UserController>() &&
          Get.find<UserController>().token.value != "") {
        Get.find<NotificationController>().saveUserDeviceInfoRequest(
            Get.find<UserController>().userModel.value.id!, value.toString());
      }
    });
  }
}
