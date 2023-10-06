import 'dart:developer';

import 'package:firebase_dynamic_links/firebase_dynamic_links.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/configs/size_config.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/splash_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/helpers/hive_boxes.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _animation;

  @override
  void initState() {
    super.initState();
    Get.find<AppConfigController>().getConfigDataRequest();
    Get.find<AppConfigController>().loadYearsJsonFile(context);
    Get.find<AppConfigController>().loadCountriesFromAssets(context);
    _controller = AnimationController(
      duration: const Duration(
        seconds: 3,
      ),
      vsync: this,
      value: 0.4,
    )..repeat(reverse: false);
    _animation = CurvedAnimation(
      parent: _controller!.view,
      curve: Curves.easeIn,
    );
    userNavigationAccordingToTheState();
  }

  @override
  dispose() {
    _controller?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        height: SizeConfig.screenHeight,
        width: SizeConfig.screenWidth,
        color: AppColors.background,
        alignment: Alignment.center,
        margin: EdgeInsets.symmetric(vertical: 30.h),
        child: Column(
          children: [
            Expanded(
              child: ScaleTransition(
                scale: _animation!,
                alignment: Alignment.center,
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    SvgDisplayComponent(
                      iconPath: AppAssets.logo,
                      height: 48.w,
                      width: 42.h,
                    ),
                    WidgetSpacer(
                      width: 12.w,
                    ),
                    RichText(
                      text: TextSpan(
                          text: AppTexts.select,
                          style: AppTextStyle.headingsH4.copyWith(
                              fontSize: 32.sp, color: AppColors.primary),
                          children: [
                            TextSpan(
                                text: AppTexts.n,
                                style: AppTextStyle.headingsH4.copyWith(
                                    fontSize: 32.sp, color: AppColors.accent),
                                children: const [TextSpan()]),
                            TextSpan(
                                text: AppTexts.elect,
                                style: AppTextStyle.headingsH4.copyWith(
                                    fontSize: 32.sp,
                                    color: AppColors.secondary500),
                                children: const [TextSpan()]),
                          ]),
                    ),
                  ],
                ),
              ),
            ),
            CupertinoActivityIndicator(
              animating: true,
              color: AppColors.generalPrimary,
              radius: kBorderRadius20,
            ),
          ],
        ),
      ),
    );
  }

  ///navigate to on boarding
  ///
  userNavigationAccordingToTheState() {
    WidgetsBinding.instance.addPostFrameCallback(
      (timeStamp) async {
        PendingDynamicLinkData? data =
            await FirebaseDynamicLinks.instance.getInitialLink();
        final queryParams = data?.link.queryParameters;
        if (queryParams?['email'] == null) {
          Future.delayed(const Duration(milliseconds: 1000), () async {
            final box = Boxes.getIsLogin();
            bool? isLogin = box.get(AppTexts.hiveIsLogin);
            if (isLogin != null && isLogin == true) {
              bool navCheck = await Get.find<SplashController>().userIsLogin();
              if (navCheck) {
                Get.find<AppConfigController>().getCandidacyRelatedData();
                Get.offAllNamed(routeDashboard);
                if (Get.context != null) {
                  // await checkVersion(Get.context!);
                }
              }
            } else {
              final guestBox = Boxes.getIsGuest();
              bool? isGuest = guestBox.get(AppTexts.hiveIsGuest);
              if (isGuest != null && isGuest == true) {
                bool navCheck =
                    await Get.find<SplashController>().guestIsLogin();
                if (navCheck) {
                  Get.find<AppConfigController>().getCandidacyRelatedData();
                  Get.offAllNamed(routeDashboard);
                  if (Get.context != null) {
                    // await checkVersion(Get.context!);
                  }
                }
              } else {
                Get.offAllNamed(routeOnBoarding);
              }
            }
          });
        } else {
          log("in else route of splash");
          if (queryParams?['email'] != null) {
            Get.offAllNamed(routeChangePassword,
                arguments: queryParams?['email']);
          } else if (queryParams?['id'] != null &&
              queryParams?['pageType'] != null) {
            if (queryParams?['pageType'] == PageTypeEnums.Politician.name) {
              Get.put(PoliticianController(isPrivateView: RxBool(false)));
              Get.put(HomeController());
              try {
                log("id ${queryParams?['id']}");
                await Get.find<PoliticianController>()
                    .getPoliticianDetailRequest(int.parse(queryParams!['id']!),
                        isPrivate: false);
                Get.toNamed(routeHomePoliticianProfile, arguments: false)
                    ?.then((value) => Get.toNamed(routeOnBoarding));
              } catch (e) {
                log("Exception in profile routing");
              }
            }
          }
        }
      },
    );
  }
}
