// ignore_for_file: use_build_context_synchronously

import 'dart:convert';
import 'dart:developer';
import 'dart:developer' as devtools;
import 'dart:io';

import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_notification_model.dart';
import 'package:select_elect/utils/util.dart';

final _firebaseMessaging = FirebaseMessaging.instance;
final FlutterLocalNotificationsPlugin foregroundFcmPlugin = FlutterLocalNotificationsPlugin();
//LOCAL NOTIFICATION
const AndroidNotificationChannel androidFcmChannel = AndroidNotificationChannel(
  'high_importance_channel', // id
  'High Importance Notifications', // title
  description: 'This channel is used for important notifications.',

  importance: Importance.max,
);

const InitializationSettings foregroundFcmSettings = InitializationSettings(
  android: AndroidInitializationSettings('app_icon'),
  iOS: DarwinInitializationSettings(
    requestAlertPermission: true,
    requestBadgePermission: true,
    requestSoundPermission: true,
    defaultPresentSound: true,
    defaultPresentBadge: true,
    defaultPresentAlert: true,
  ),
);

// TODO this houses the methods on fcm;
Future<void> initAndroidForegroundFcm() async {
  await foregroundFcmPlugin
      .resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()
      ?.createNotificationChannel(androidFcmChannel);
}

Future<void> enableIOSForeground() async {
  await _firebaseMessaging.setForegroundNotificationPresentationOptions(
    alert: true,
    badge: true,
    sound: true,
  );
}

Future<void> disableIOSForeground() async {
  await _firebaseMessaging.setForegroundNotificationPresentationOptions(
    alert: false,
    badge: false,
    sound: false,
  );
}

Future<void> firebaseMessagingBackgroundHandler(RemoteMessage message) async {
  onBgNotification(
    message,
  );
}

Future<void> requestDeviceFcmPermissions() async {
  NotificationSettings settings = await _firebaseMessaging.requestPermission(
    alert: true,
    sound: true,
    badge: true,
    announcement: false,
    carPlay: true,
    criticalAlert: false,
    provisional: false,
  );
  final status = settings.authorizationStatus;
  if (status == AuthorizationStatus.authorized) {
    log("User granted permission");
  } else if (status == AuthorizationStatus.provisional) {
    log("User granted provisional permission");
  } else {
    log("User declined or has not accepted permission: $status");
  }
}

Future<void> checkPermissions() async {
  var status = await FirebaseMessaging.instance.getNotificationSettings();
  if (status.authorizationStatus.name.toLowerCase() == "granted") {
    devtools.log("=> Permission Granted Successfully.");
  } else {
    await FirebaseMessaging.instance.requestPermission(
      alert: true,
      announcement: false,
      badge: true,
      carPlay: false,
      criticalAlert: false,
      provisional: false,
      sound: true,
    );
  }
}

Future<void> handleInitialFcmMessage(
  BuildContext context,
) async {
  RemoteMessage? initialMessage = await _firebaseMessaging.getInitialMessage();
  if (initialMessage != null) {
    await handleNotificationClick(
      initialMessage,
      context,
      initialMessage.data,
      true,
    );
  }
  FirebaseMessaging.onMessageOpenedApp.listen((RemoteMessage message) async {
    await onTapBgNotification(message, context, message.data);
  });
}

// HANDLING SHOW NOTIFICATIONS
Future<void> onBgNotification(RemoteMessage message) async {
  final msg = "Handling a background notification ${message.data}";
  final msg2 = "Handling a background notification title ${message.notification?.title}";
  final msg4 = "Handling a background notification body ${message.notification?.body}";
  final msg3 = "Handling a background notification $message";

  log("data = $msg");
  log("notification = $msg2");
  log("message = $msg3");
  log("message = $msg4");
  //
  // final InitializationSettings initializationSettings =
  //     InitializationSettings(android: foregroundFcmSettings.android, iOS: null, macOS: null);
  //
  // await foregroundFcmPlugin.initialize(initializationSettings);
  // const AndroidNotificationDetails androidNotificationDetails = AndroidNotificationDetails(
  //   'mychannel',
  //   'channela',
  //   channelDescription: 'your channel description',
  //   importance: Importance.max,
  //   priority: Priority.high,
  //   ticker: 'ticker',
  //   styleInformation: MediaStyleInformation(
  //     htmlFormatContent: true,
  //     htmlFormatTitle: true,
  //   ),
  // );
  //
  // const NotificationDetails platformChannelSpecifics =
  //     NotificationDetails(android: androidNotificationDetails);
  // await foregroundFcmPlugin.show(
  //   0,
  //   "DummyTest",
  //   "Description",
  //   platformChannelSpecifics,
  //   payload: "My PayLoad",
  // );
}

//HANDLING TAPS

Future<void> onTapBgNotification(
    RemoteMessage message, BuildContext context, Object? object) async {
  await handleNotificationClick(message, context, object, false);
}

Future<void> handleNotificationClick(
  RemoteMessage message,
  BuildContext context,
  Object? object,
  bool isFromInitial,
) async {
  try {
    ///like pages--------->
    if (message.data['model_name'] == "Like" &&
        message.data['entity_name'] == PageTypeEnums.Politician.name) {
      Get.find<NotificationController>()
          .routeToPoliticianProfile(int.parse(message.data['entity_id'].toString()));
    } else if (message.data['model_name'] == "Like" &&
        message.data['entity_name'] == PageTypeEnums.Political_Party.name) {
      Get.find<NotificationController>()
          .routeToPartyProfile(int.parse(message.data['entity_id'].toString()));
    } else if (message.data['model_name'] == "Like" &&
        message.data['entity_name'] == PageTypeEnums.Organization.name) {
      Get.find<NotificationController>()
          .routeToOrganizationProfile(int.parse(message.data['entity_id'].toString()));
    } else if (message.data['model_name'] == "Like" &&
        message.data['entity_name'] == PageTypeEnums.Business.name) {
      Get.find<NotificationController>()
          .routeToBusinessProfile(int.parse(message.data['entity_id'].toString()));
    } else {}

    ///follow  navigation ----->
    if (message.data['body'].toString().contains("followed") &&
        message.data['entity_name'] == PageTypeEnums.Politician.name) {
      Get.find<NotificationController>()
          .routeToPoliticianProfile(int.parse(message.data['model_id'].toString()));
    } else if (message.data['body'].toString().contains("followed") &&
        message.data['entity_name'] == PageTypeEnums.Political_Party.name) {
      Get.find<NotificationController>()
          .routeToPartyProfile(int.parse(message.data['model_id'].toString()));
    } else if (message.data['body'].toString().contains("followed") &&
        message.data['entity_name'] == PageTypeEnums.Organization.name) {
      Get.find<NotificationController>()
          .routeToOrganizationProfile(int.parse(message.data['model_id'].toString()));
    } else if (message.data['body'].toString().contains("followed") &&
        message.data['entity_name'] == PageTypeEnums.Business.name) {
      Get.find<NotificationController>()
          .routeToBusinessProfile(int.parse(message.data['model_id'].toString()));
    } else if (message.data['body'].toString().contains("followed you") &&
        message.data['entity_name'] == "User") {
      Get.find<NotificationController>().routeToUserProfile();
    } else {}

    ///comment Navigation--------->
    if (message.data['model_name'] == "Comment" &&
        message.data['body'].toString().contains("commented on your post")) {
      log("Go to Comment screen");
      Get.find<NotificationController>()
          .goToCommentScreen(int.parse(message.data['model_id'].toString()));
    } else if (message.data['model_name'] == "Comment" &&
        message.data['body'].toString().contains("commented on")) {
      log("Go to Politician Comment screen");
      Get.find<NotificationController>()
          .goToCommentScreen(int.parse(message.data['model_id'].toString()));
    }

    ///Volunteer Navigation --------->
    if (message.data['body'].toString().contains("sent a volunteer request")) {
      Get.find<NotificationController>().goToVolunteerDetailScreen(
          message.data['entity_id'].toString(), message.data['volunteer_id'].toString());
    }

    ///Order detail Navigation--->
    if (message.data['model_name'] == "Order" &&
        message.data['entity_name'] == PageTypeEnums.Business.name) {
      Get.find<NotificationController>()
          .goToOrderDetailScreen(int.parse(message.data['model_id'].toString()));
    }

    ///member request Navigation -------->
    if (message.data['body'].toString().contains("member request")) {
      if (message.data['entity_name'] == PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
        Get.find<NotificationController>().myNotificationModel = GlobalNotificationModel();
        Get.find<NotificationController>().myNotificationModel?.modelId =
            int.parse(message.data['model_id'].toString());

        Get.find<NotificationController>().update();
        Get.find<NotificationController>()
            .goToMemberRequestScreen(true, int.parse(message.data['entity_id'].toString()));
      } else {
        Get.find<NotificationController>().myNotificationModel = GlobalNotificationModel();
        Get.find<NotificationController>().myNotificationModel?.modelId =
            int.parse(message.data['model_id'].toString());
        Get.find<NotificationController>().update();
        Get.find<NotificationController>()
            .goToMemberRequestScreen(false, int.parse(message.data['entity_id'].toString()));
      }
    }

    ///Event Invitation routing---->
    if (message.data['entity_name'] == "Event" &&
        message.data['body'].toString().contains(" sent an invitation")) {
      Get.find<NotificationController>()
          .goToEventDetailScreen(int.parse(message.data['entity_id'].toString()));
    }

    ///Meeting invite Routing ---->
    if (message.data['entity_name'] == "Meeting") {
      Get.find<NotificationController>()
          .goToMeetingDetailScreen(int.parse(message.data['entity_id'].toString()));
    }

    ///post like - routing---->
    if (message.data['body'].toString().contains("Liked your Post") &&
        message.data['model_name'] == "Post") {
      Get.find<NotificationController>()
          .goToPostLikeScreen(int.parse(message.data['model_id'].toString()));
    }
  } catch (e) {
    log('OnTap Bg notification ${e.toString()}');
  }

  ///TODO of background notification click
}

Future onTapFgNotification(RemoteMessage? message, BuildContext context) async {
  try {
    if (message != null) {
      ///like pages--------->
      if (message.data['model_name'] == "Like" &&
          message.data['entity_name'] == PageTypeEnums.Politician.name) {
        Get.find<NotificationController>()
            .routeToPoliticianProfile(int.parse(message.data['entity_id'].toString()));
      } else if (message.data['model_name'] == "Like" &&
          message.data['entity_name'] == PageTypeEnums.Political_Party.name) {
        Get.find<NotificationController>()
            .routeToPartyProfile(int.parse(message.data['entity_id'].toString()));
      } else if (message.data['model_name'] == "Like" &&
          message.data['entity_name'] == PageTypeEnums.Organization.name) {
        Get.find<NotificationController>()
            .routeToOrganizationProfile(int.parse(message.data['entity_id'].toString()));
      } else if (message.data['model_name'] == "Like" &&
          message.data['entity_name'] == PageTypeEnums.Business.name) {
        Get.find<NotificationController>()
            .routeToBusinessProfile(int.parse(message.data['entity_id'].toString()));
      } else {}

      ///follow  navigation ----->
      if (message.data['body'].toString().contains("followed") &&
          message.data['entity_name'] == PageTypeEnums.Politician.name) {
        Get.find<NotificationController>()
            .routeToPoliticianProfile(int.parse(message.data['model_id'].toString()));
      } else if (message.data['body'].toString().contains("followed") &&
          message.data['entity_name'] == PageTypeEnums.Political_Party.name) {
        Get.find<NotificationController>()
            .routeToPartyProfile(int.parse(message.data['model_id'].toString()));
      } else if (message.data['body'].toString().contains("followed") &&
          message.data['entity_name'] == PageTypeEnums.Organization.name) {
        Get.find<NotificationController>()
            .routeToOrganizationProfile(int.parse(message.data['model_id'].toString()));
      } else if (message.data['body'].toString().contains("followed") &&
          message.data['entity_name'] == PageTypeEnums.Business.name) {
        Get.find<NotificationController>()
            .routeToBusinessProfile(int.parse(message.data['model_id'].toString()));
      } else if (message.data['body'].toString().contains("followed you") &&
          message.data['entity_name'] == "User") {
        Get.find<NotificationController>().routeToUserProfile();
      } else {}

      ///comment Navigation--------->
      if (message.data['model_name'] == "Comment" &&
          message.data['body'].toString().contains("commented on your post")) {
        log("Go to Comment screen");
        Get.find<NotificationController>()
            .goToCommentScreen(int.parse(message.data['model_id'].toString()));
      } else if (message.data['model_name'] == "Comment" &&
          message.data['body'].toString().contains("commented on")) {
        log("Go to Politician Comment screen");
        Get.find<NotificationController>()
            .goToCommentScreen(int.parse(message.data['model_id'].toString()));
      }

      ///Volunteer Navigation --------->
      if (message.data['body'].toString().contains("sent a volunteer request")) {
        Get.find<NotificationController>().goToVolunteerDetailScreen(
            message.data['entity_id'].toString(), message.data['volunteer_id'].toString());
      }

      ///Order detail Navigation--->
      if (message.data['model_name'] == "Order" &&
          message.data['entity_name'] == PageTypeEnums.Business.name) {
        Get.find<NotificationController>()
            .goToOrderDetailScreen(int.parse(message.data['model_id'].toString()));
      }

      ///member request Navigation -------->
      if (message.data['body'].toString().contains("member request")) {
        if (message.data['entity_name'] ==
            PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
          Get.find<NotificationController>().myNotificationModel = GlobalNotificationModel();
          Get.find<NotificationController>().myNotificationModel?.modelId =
              int.parse(message.data['model_id'].toString());

          Get.find<NotificationController>().update();
          Get.find<NotificationController>()
              .goToMemberRequestScreen(true, int.parse(message.data['entity_id'].toString()));
        } else {
          Get.find<NotificationController>().myNotificationModel = GlobalNotificationModel();
          Get.find<NotificationController>().myNotificationModel?.modelId =
              int.parse(message.data['model_id'].toString());
          Get.find<NotificationController>().update();
          Get.find<NotificationController>()
              .goToMemberRequestScreen(false, int.parse(message.data['entity_id'].toString()));
        }
      }

      ///Event Invitation routing
      if (message.data['entity_name'] == "Event" &&
          message.data['body'].toString().contains(" sent an invitation")) {
        Get.find<NotificationController>()
            .goToEventDetailScreen(int.parse(message.data['entity_id'].toString()));
      }

      ///Meeting invite Routing ---->
      if (message.data['entity_name'] == "Meeting") {
        Get.find<NotificationController>()
            .goToMeetingDetailScreen(int.parse(message.data['entity_id'].toString()));
      }

      ///post like - routing---->
      if (message.data['body'].toString().contains("Liked your Post") &&
          message.data['model_name'] == "Post") {
        Get.find<NotificationController>()
            .goToPostLikeScreen(int.parse(message.data['model_id'].toString()));
      }
    }
  } catch (e) {
    log('onTap Fg Notification ${e.toString()}');
  }

  ///TODO of notification on tap
}

void onFgNotification(BuildContext context) {
  FirebaseMessaging.onMessage.listen((RemoteMessage message) async {
    try {
      RemoteNotification? notification = message.notification;
      String? title;
      String? body;
      log("-->Notification data--> ${message.data.toString()}");
      log("-->Notification --> ${message.notification?.title}");
      log("-->Notification --> ${message.notification?.body}");
      log("-->Notification messgae.no--> ${message.notification.toString()}");
      if (message.notification != null) {
        title = message.notification!.title;
        body = message.notification!.body;
      }

      Get.find<NotificationController>().getNotificationsListingRequest();
      if (Platform.isAndroid) {
        if (notification != null) {
          Util.showNotificationOnAndroid(
            message,
            title.toString(),
            body.toString(),
            context,
            payload: json.encode(message.data),
          );

          // BigTextStyleInformation bigTextStyleInformation = BigTextStyleInformation(
          //   message.notification!.body.toString(),
          //   htmlFormatBigText: true,
          //   contentTitle: message.notification!.title.toString(),
          //   htmlFormatContentTitle: true,
          // );
          // AndroidNotificationDetails androidPlatformChannelSpecifies =
          //     AndroidNotificationDetails(
          //   "aizazHasUniqueId!%",
          //   "aizazChannelName4324",
          //   importance: Importance.high,
          //   styleInformation: bigTextStyleInformation,
          //   priority: Priority.high,
          //   playSound: true,
          //   // sound: const RawResourceAndroidNotificationSound('riseup'),
          //   color: const Color.fromARGB(255, 0, 77, 139),
          // );
          //
          // DarwinNotificationDetails iosPlatformChannelSpecifies =
          //     const DarwinNotificationDetails();
          // NotificationDetails platformChannelSpecifies = NotificationDetails(
          //   android: androidPlatformChannelSpecifies,
          //   iOS: iosPlatformChannelSpecifies,
          // );
          // await foregroundFcmPlugin.show(
          //   0,
          //   message.notification?.title,
          //   message.notification?.body,
          //   platformChannelSpecifies,
          //   payload: message.data["body"],
          // );
        }
      }
    } catch (e) {
      log("Caught onFg notification (match) error - $e");
    }
  });
}
