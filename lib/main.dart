import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/firebase_options.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/fcm_config.dart';
import 'package:select_elect/utils/util.dart';

import 'helpers/get_di.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);
  await init();
  FirebaseMessaging.onBackgroundMessage(firebaseMessagingBackgroundHandler);

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return AnnotatedRegion(
      value: const SystemUiOverlayStyle(
        statusBarColor: AppColors.background,
        statusBarIconBrightness: Brightness.dark,
        statusBarBrightness: Brightness.light,
        systemNavigationBarColor: AppColors.background,
        systemNavigationBarIconBrightness: Brightness.dark,
      ),
      child: ScreenUtilInit(
          // designSize: Size(MediaQuery.of(context).size.width,
          //     MediaQuery.of(context).size.height),
          splitScreenMode: true,
          builder: (context, child) {
            final easyLoading = EasyLoading.init();
            return GetMaterialApp(
              debugShowCheckedModeBanner: false,
              theme: ThemeData(
                useMaterial3: false,
              ),
              builder: (context, child) {
                ScreenUtil.init(
                  context,
                  designSize:
                      Size(MediaQuery.of(context).size.width, MediaQuery.of(context).size.height),
                );
                child = easyLoading(context, child);
                Util.setEasyLoading();
                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaler: TextScaler.linear(1.sp)),
                  child: child,
                );
              },
              getPages: Routes.routes,
              initialRoute: routeSplash,
              defaultTransition: Transition.fade,
              transitionDuration: const Duration(milliseconds: 200),
            );
          }),
    );
  }
}
