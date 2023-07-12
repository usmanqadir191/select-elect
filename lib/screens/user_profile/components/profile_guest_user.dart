import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/circle_border_box.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ProfileGuestUser extends StatelessWidget {
  const ProfileGuestUser({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColors.primary100,
          borderRadius: BorderRadius.circular(kBorderRadius8)),
      child: Column(
        children: [
          Get.find<AuthApiController>().isGuest.isFalse
              ? Column(
                  children: [
                    Text(
                      AppTexts.createAccountToContinue,
                      style: AppTextStyle.headingH6.copyWith(fontSize: 24.sp),
                    ),
                    WidgetSpacer(
                      height: 24.h,
                    ),
                    MainButtonWithIcon(
                      onTap: () {
                        Get.find<AuthenticationController>().isEmailSelected.value = true;
                        Get.toNamed(routeSignUp);
                      },
                      isActive: true,
                      title: AppTexts.signUpWithEmail,
                      color: AppColors.primary,
                      isOutlined: false,
                      isBefore: true,
                      textColor: AppColors.background,
                      iconPath: AppAssets.email,
                      iconColor: AppColors.background,
                    ),
                    WidgetSpacer(
                      height: 8.h,
                    ),
                    MainButtonWithIcon(
                      onTap: () {
                        Get.find<AuthenticationController>().isEmailSelected.value =
                            false;
                        Get.toNamed(routeSignUp);
                      },
                      isActive: true,
                      title: AppTexts.continueWithPhone,
                      isBefore: true,
                      isOutlined: true,
                      textColor: AppColors.generalPrimary,
                      iconPath: AppAssets.phone,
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
                          imagePath: AppAssets.googleLogo,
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
                            imagePath: AppAssets.appleLogo,
                            height: 24.h,
                            width: 24.w,
                          ),
                        ))
                      ],
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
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
                                .copyWith(color: AppColors.secondary),
                          ),
                        )
                      ],
                    ),
                  ],
                )
              : Column(
                  children: [
                    ClipOval(
                      child: Image.asset(
                        AppAssets.userImage,
                        width: 80.w,
                        height: 80.w,
                        fit: BoxFit.cover,
                      ),
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    Text(
                      "Cory Skinner",
                      style: AppTextStyle.headingH6.copyWith(
                        fontSize: 20.sp,
                      ),
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    Row(
                      children: [
                        Expanded(
                          child: MainButton(
                            title: AppTexts.viewProfile,
                            isActive: true,
                            padding: EdgeInsets.symmetric(vertical: 10.h),
                            titleStyle: AppTextStyle.bodyNormalBold
                                .copyWith(fontSize: 16.sp, color: AppColors.background),
                            onTap: () {
                              Get.toNamed(routesUserProfile);
                            },
                          ),
                        ),
                        WidgetSpacer(
                          width: 8.w,
                        ),
                        CommonIconButton(
                          svg: AppAssets.editSvg,
                          // height: ,

                          onTap: () {},
                          fillColor: AppColors.white,
                        ),
                      ],
                    )
                  ],
                )
        ],
      ),
    );
  }
}
