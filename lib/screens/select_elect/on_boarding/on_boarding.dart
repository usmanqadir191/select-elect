import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/configs/size_config.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/constants/space_constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';

class OnBoarding extends StatefulWidget {
  const OnBoarding({Key? key}) : super(key: key);

  @override
  State<OnBoarding> createState() => _OnBoardingState();
}

class _OnBoardingState extends State<OnBoarding> {
  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Container(
          height: SizeConfig.screenHeight,
          width: SizeConfig.screenWidth,
          color: AppColors.background,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 12.sp),
                child: const Column(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    MainButtonWithIcon(
                      title: AppTexts.signUpWithEmail,
                      color: AppColors.primary,
                      isOutlined: false,
                      isBefore: true,
                      textColor: AppColors.background,
                      iconPath: AssetNames.email,
                    ),
                    MainButtonWithIcon(
                      title: AppTexts.signUpWithEmail,
                      isBefore: true,
                      isOutlined: true,
                      textColor: AppColors.background,
                      iconPath: AssetNames.email,
                    ),
                    MainButtonWithIcon(
                      title: AppTexts.signUpWithEmail,
                      isBefore: true,
                      isOutlined: true,
                      textColor: AppColors.background,
                      iconPath: AssetNames.email,
                    ),
                  ],
                ),
              ),
            ],
          )),
    );
  }
}
