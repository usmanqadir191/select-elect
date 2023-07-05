import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import '../controller/dashboard_controller.dart';

Future<void> init() async {
  // Controller

  Get.lazyPut(() => DashboardController());
  Get.lazyPut(() => HomeController());

  //
  // await Hive.initFlutter();
  //
  // Hive.registerAdapter<UserModel>(UserModelAdapter());
  //
  // await Hive.openBox<UserModel>(AppTexts.hiveUserModel);
  // await Hive.openBox(AppTexts.hiveIsLogin);
  // await Hive.openBox(AppTexts.hiveIsGuest);
  // await Hive.openBox(AppTexts.hiveToken);
  // await Hive.openBox(AppTexts.hiveCurrentWorkingUrl);
  //
  // FlutterNativeSplash.remove();
}
