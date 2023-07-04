import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/configs/size_config.dart';
import 'package:select_elect/constants/space_constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    onBoardingNavigation();
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
        height: SizeConfig.screenHeight,
        width: SizeConfig.screenWidth,
        color: AppColors.background,
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgDisplayComponent(
                iconPath: AssetNames.logo,
                height: 45.sp,
                width: 45.sp,
              ),
              sizeW7sp,
              ImageDisplayComponent(
                imagePath: AssetNames.name,
                width: 250.sp,
              ),
            ],
          ),
        ),
      ),
    );
  }

  ///navigate to on boarding
  ///
  onBoardingNavigation() {
    WidgetsBinding.instance.addPostFrameCallback((timeStamp) async {
      Future.delayed(const Duration(seconds: 3), () {
        Get.offAllNamed(routeOnBoarding);
      });
    });
  }
}
