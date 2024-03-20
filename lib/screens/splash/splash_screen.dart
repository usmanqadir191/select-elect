import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/size_config.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> with TickerProviderStateMixin {
  AnimationController? _controller;
  Animation<double>? _animation;

  @override
  void initState() {
    super.initState();
    Get.find<AppConfigController>().getAppSettingRequest();
    Get.find<AppConfigController>().getConfigDataRequest();
    Get.find<AppConfigController>().getStatesRequest();

    Get.find<AppConfigController>().loadYearsJsonFile(context);
    Get.find<AppConfigController>().loadCountriesFromAssets(context);
    _controller = AnimationController(
      duration: const Duration(
        seconds: 3,
      ),
      vsync: this,
      value: 0.5,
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
                child: SvgDisplayComponent(
                  iconPath: AppAssets.appIcon,
                  height: 150.w,
                  width: 150.w,
                  type: "asset",
                ),

                // Row(
                //   mainAxisAlignment: MainAxisAlignment.center,
                //   crossAxisAlignment: CrossAxisAlignment.center,
                //   children: [
                //
                //     // WidgetSpacer(
                //     //   width: 12.w,
                //     // ),
                //     // RichText(
                //     //   text: TextSpan(
                //     //       text: AppTexts.select,
                //     //       style: AppTextStyle.headingsH4
                //     //           .copyWith(fontSize: 32.sp, color: AppColors.primary),
                //     //       children: [
                //     //         TextSpan(
                //     //             text: AppTexts.n,
                //     //             style: AppTextStyle.headingsH4
                //     //                 .copyWith(fontSize: 32.sp, color: AppColors.accent),
                //     //             children: const [TextSpan()]),
                //     //         TextSpan(
                //     //             text: AppTexts.elect,
                //     //             style: AppTextStyle.headingsH4
                //     //                 .copyWith(fontSize: 32.sp, color: AppColors.secondary500),
                //     //             children: const [TextSpan()]),
                //     //       ]),
                //     // ),
                //   ],
                // ),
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
        await checkForUserLoginRouting();
        await handleDynamicLinksViaListener();
      },
    );
  }
}
