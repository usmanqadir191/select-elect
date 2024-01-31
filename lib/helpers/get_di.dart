import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter_downloader/flutter_downloader.dart';
import 'package:get/get.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/cart_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/endorsements_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/follow_unfollow_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/like_unlike_data_controller.dart';
import 'package:select_elect/controller/local_data_Controllers/volunteers_data_controller.dart';
import 'package:select_elect/controller/local_data_controllers/post_synchronization_controller.dart';
import 'package:select_elect/controller/notificaion_controller.dart';
import 'package:select_elect/controller/splash_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/fcm_config.dart';
import 'package:select_elect/model/global/user_global.dart';

import '../controller/dashboard_controller.dart';

Future<void> init() async {
  // Controller

  Get.lazyPut(() => DashboardController());
  Get.lazyPut(() => AuthApiController());
  Get.lazyPut(() => UserController());
  Get.lazyPut(() => SplashController());
  Get.lazyPut(() => NotificationController());
  Get.lazyPut(() => AppConfigController());
  Get.lazyPut(() => CommonApiController());
  Get.lazyPut(() => EndorsementsDataController());
  Get.lazyPut(() => FollowUnFollowDataController());
  Get.lazyPut(() => LikeUnLikeDataController());
  Get.lazyPut(() => VolunteersDataController());
  Get.lazyPut(() => FollowUnFollowDataController());
  Get.lazyPut(() => PostSynchronizationController());
  Get.lazyPut(() => CartController());
  Get.lazyPut(() => IssuesController());

  await Hive.initFlutter();
  Hive.registerAdapter<UserGlobal>(UserGlobalAdapter());

  await Hive.openBox<UserGlobal>(AppTexts.hiveUserModel);
  await Hive.openBox(AppTexts.hiveIsLogin);
  await Hive.openBox(AppTexts.hiveIsGuest);
  await Hive.openBox(AppTexts.hiveToken);
  await Hive.openBox(AppTexts.appConfig);
  await Hive.openBox(AppTexts.appConfigStates);
  await Hive.openBox(AppTexts.configGetTime);
  await Hive.openBox(AppTexts.discoverSearchBox);

  await checkPermissions();
  if (GetPlatform.isIOS) {
    await enableIOSForeground();
  } else if (GetPlatform.isAndroid) {
    await initAndroidForegroundFcm();
  }

  // await initAndroidForegroundFcm();
  // await enableIOSForeground();
  await requestDeviceFcmPermissions();
  await FirebaseMessaging.instance.getInitialMessage();
  // Flutter downloader initialization
  await FlutterDownloader.initialize(
      debug: true, // optional: set to false to disable printing logs to console (default: true)
      ignoreSsl: true // option: set to false to disable working with http links (default: false)
      );
}

Future<void> hiveInIt() async {
  await Hive.initFlutter();
  await Hive.openBox<UserGlobal>(AppTexts.hiveUserModel);
  await Hive.openBox(AppTexts.hiveIsLogin);
  await Hive.openBox(AppTexts.hiveIsGuest);
  await Hive.openBox(AppTexts.hiveToken);
  await Hive.openBox(AppTexts.appConfig);
  await Hive.openBox(AppTexts.appConfigStates);
  await Hive.openBox(AppTexts.configGetTime);
  await Hive.openBox(AppTexts.discoverSearchBox);
}
