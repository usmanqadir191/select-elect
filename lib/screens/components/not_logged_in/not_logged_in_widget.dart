import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/circle_border_box.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class NotLoggedIn extends StatelessWidget {
  const NotLoggedIn({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              Text(
                AppTexts.createAnAccountToContinue,
                style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
              ),
            ],
          ),
          WidgetSpacer(
            height: 24.h,
          ),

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
          WidgetSpacer(
            height: 8.h,
          ),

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
          WidgetSpacer(
            height: 8.h,
          ),

          ///continue as guest button widget
          const MainButtonWithIcon(
            title: AppTexts.continueAsGuest,
            isBefore: true,
            isOutlined: true,
            textColor: AppColors.generalPrimary,
            iconPath: AssetNames.person,
            iconColor: AppColors.generalPrimary,
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ///sign in with google button
              CircleBorderedBox(
                  child: ImageDisplayComponent(
                imagePath: AssetNames.googleLogo,
                height: 24.h,
                width: 24.w,
              )),

              //spacer
              WidgetSpacer(
                width: 16.w,
              ),

              //sign in with apple button widget
              CircleBorderedBox(
                  child: Center(
                child: ImageDisplayComponent(
                  imagePath: AssetNames.appleLogo,
                  height: 24.h,
                  width: 24.w,
                ),
              ))
            ],
          ),
          //spacer
          WidgetSpacer(
            height: 16.h,
          ),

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
              WidgetSpacer(
                width: 2.w,
              ),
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
    );
  }
}
