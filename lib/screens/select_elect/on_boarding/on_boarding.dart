import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/configs/size_config.dart';
import 'package:select_elect/constants/space_constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/circle_border_box.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';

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
      body: SafeArea(
        child: Container(
            height: SizeConfig.screenHeight,
            width: SizeConfig.screenWidth,
            color: AppColors.background,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 30.sp),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Text(
                        AppTexts.welcomeTo,
                        style:
                            AppTextStyle.headingsH4.copyWith(fontSize: 29.sp),
                      ),
                      size8sp,
                      ImageDisplayComponent(
                        imagePath: AssetNames.name,
                        width: 160.sp,
                      ),
                      size15sp,
                      Text(
                        AppTexts.purpose,
                        style: AppTextStyle.bodyNormalRegular
                            .copyWith(fontSize: 13.sp),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      const MainButtonWithIcon(
                        title: AppTexts.signUpWithEmail,
                        color: AppColors.primary,
                        isOutlined: false,
                        isBefore: true,
                        textColor: AppColors.background,
                        iconPath: AssetNames.email,
                        iconColor: AppColors.background,
                      ),
                      size7sp,
                      const MainButtonWithIcon(
                        title: AppTexts.signUpWithPhone,
                        isBefore: true,
                        isOutlined: true,
                        textColor: AppColors.generalPrimary,
                        iconPath: AssetNames.phone,
                        iconColor: AppColors.generalPrimary,
                      ),
                      size7sp,
                      const MainButtonWithIcon(
                        title: AppTexts.continueAsGuest,
                        isBefore: true,
                        isOutlined: true,
                        textColor: AppColors.generalPrimary,
                        iconPath: AssetNames.person,
                        iconColor: AppColors.generalPrimary,
                      ),
                      size12sp,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          CircleBorderedBox(
                              child: ImageDisplayComponent(
                            imagePath: AssetNames.googleLogo,
                            height: 25.sp,
                            width: 25.sp,
                          )),
                          sizeW14sp,
                          CircleBorderedBox(
                              child: Center(
                            child: ImageDisplayComponent(
                              imagePath: AssetNames.appleLogo,
                              height: 25.sp,
                              width: 25.sp,
                            ),
                          ))
                        ],
                      ),
                      size8sp,
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          const Text(
                            AppTexts.alreadyHaveAnAccount,
                            style: AppTextStyle.bodyNormalRegular,
                          ),
                          sizeW2sp,
                          InkWell(
                            onTap: () {
                              Get.offNamed(routeLogin);
                            },
                            child: Text(
                              AppTexts.login,
                              style: AppTextStyle.headingsH4
                                  .copyWith(color: AppColors.Secondary),
                            ),
                          )
                        ],
                      )
                    ],
                  ),
                ],
              ),
            )),
      ),
    );
  }
}
