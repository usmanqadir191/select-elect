import 'dart:io';
import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_easyloading/flutter_easyloading.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/utils/util.dart';
import 'helpers/get_di.dart';

Future<void> main() async {
  await init();
  WidgetsFlutterBinding.ensureInitialized();
  if (Platform.isIOS) {
    await Firebase.initializeApp(
        options: const FirebaseOptions(
            apiKey: "AIzaSyBySinAiWmeemuPecbZ6ihc3y2XESNYwCw",
            appId: "1:403202331111:ios:fa64f53a8c1e8ba556ad42",
            messagingSenderId: "403202331111",
            projectId: "selectnelect-21efb"));
  } else {
    await Firebase.initializeApp();
  }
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
          designSize: const Size(390, 900),
          minTextAdapt: true,
          splitScreenMode: true,
          builder: (context, child) {
            final easyLoading = EasyLoading.init();
            return GetMaterialApp(
              debugShowCheckedModeBanner: false,
              builder: (context, child) {
                ScreenUtil.init(
                  context,
                  designSize: const Size(390, 900),
                );
                child = easyLoading(context, child);
                Util.setEasyLoading();
                return MediaQuery(
                  data: MediaQuery.of(context).copyWith(textScaleFactor: 1.sp),
                  child: child,
                );
              },
              theme: ThemeData(
                colorScheme: ColorScheme.fromSeed(seedColor: AppColors.primary),
                //  useMaterial3: true,
              ),
              getPages: Routes.routes,
              initialRoute: routeSplash,
              defaultTransition: Transition.rightToLeft,
              transitionDuration: const Duration(milliseconds: 300),
            );
          }),
    );
  }
}
