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
              padding: EdgeInsets.symmetric(vertical: 15.sp),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.sp),
                    child: Column(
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
                  ),
                  Expanded(
                    child: Container(
                      decoration: const BoxDecoration(
                          image: DecorationImage(
                              image: AssetImage(
                                AssetNames.whiteHouseLogo,
                              ),
                              fit: BoxFit.cover)),
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 15.sp),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.end,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ///continue with email button widget
                            ///
                            MainButtonWithIcon(
                              onTap: () {
                                Get.toNamed(routeSignUp, arguments: [true]);
                              },
                              isActive: true,
                              title: AppTexts.signUpWithEmail,
                              color: AppColors.primary,
                              isOutlined: false,
                              isBefore: true,
                              textColor: AppColors.background,
                              iconPath: AssetNames.email,
                              iconColor: AppColors.background,
                            ),

                            //spacer
                            size7sp,

                            ///continue with phone button widget
                            ///
                            MainButtonWithIcon(
                              onTap: () {
                                Get.toNamed(routeSignUp, arguments: [false]);
                              },
                              isActive: true,
                              title: AppTexts.continueWithPhone,
                              isBefore: true,
                              isOutlined: true,
                              textColor: AppColors.generalPrimary,
                              iconPath: AssetNames.phone,
                              iconColor: AppColors.generalPrimary,
                            ),

                            //spacer
                            size7sp,

                            ///continue as guest button widget
                            const MainButtonWithIcon(
                              title: AppTexts.continueAsGuest,
                              isBefore: true,
                              isOutlined: true,
                              textColor: AppColors.generalPrimary,
                              iconPath: AssetNames.person,
                              iconColor: AppColors.generalPrimary,
                            ),
                            size12sp,
                          ],
                        ),
                      ),
                    ),
                  ),

                  ///social login and already have an account widget
                  ///
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 15.sp),
                    child: Column(
                      children: [
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.center,
                          children: [
                            ///sign in with google button
                            CircleBorderedBox(
                                child: ImageDisplayComponent(
                              imagePath: AssetNames.googleLogo,
                              height: 25.sp,
                              width: 25.sp,
                            )),

                            //spacer
                            sizeW14sp,

                            //sign in with apple button widget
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
                        //spacer
                        size8sp,

                        ///already have an account widget
                        ///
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
                                Get.toNamed(routeLogin);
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
                  ),
                ],
              ),
            )),
      ),
    );
  }
}
