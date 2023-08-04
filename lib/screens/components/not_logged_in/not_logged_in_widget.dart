import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/user_local_model.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/circle_border_box.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/util.dart';

class NotLoggedIn extends StatelessWidget {
  const NotLoggedIn({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Get.lazyPut(() => AuthenticationController());
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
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
              Get.find<AuthenticationController>().isEmailSelected.value = true;
              Get.find<AuthenticationController>().isSocialSignup.value = false;
              Get.find<AuthenticationController>().update();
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

          //spacer
          WidgetSpacer(
            height: 8.h,
          ),

          ///continue with phone button widget
          ///
          MainButtonWithIcon(
            onTap: () {
              Get.find<AuthenticationController>().isEmailSelected.value =
                  false;
              Get.find<AuthenticationController>().isSocialSignup.value = false;
              Get.find<AuthenticationController>().update();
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
              GestureDetector(
                onTap: () async {
                  Get.find<AuthenticationController>().isSocialSignup.value =
                      true;
                  Get.find<AuthenticationController>().connectedWith.value =
                      AppTexts.connectedWithGoogle;
                  Get.find<AuthenticationController>().update();
                  Util.showLoading(AppTexts.pleaseWait);
                  UserLocalModel? userModel =
                      await Get.find<AuthenticationController>()
                          .googleAuthSignIn();
                  if (userModel?.email != null) {
                    GeneralResponseModel? generalResponseModel =
                        await Get.find<AuthApiController>()
                            .loginWithGoogle(userModel!);
                    if (generalResponseModel?.status?.success == false &&
                        (generalResponseModel?.status?.message
                                ?.contains("User does not exists") ??
                            false)) {
                      Get.toNamed(routeSignUp);
                    }
                  } else {
                    Util.dismiss();
                  }
                },
                child: CircleBorderedBox(
                    child: ImageDisplayComponent(
                  imagePath: AppAssets.googleLogo,
                  height: 24.h,
                  width: 24.w,
                )),
              ),

              //spacer
              WidgetSpacer(
                width: 16.w,
              ),

              //sign in with apple button widget
              GestureDetector(
                onTap: () async {
                  Get.find<AuthenticationController>().isSocialSignup.value =
                      true;
                  Get.find<AuthenticationController>().connectedWith.value =
                      AppTexts.connectedWithGoogle;
                  Get.find<AuthenticationController>().update();
                  await Get.find<AuthenticationController>().appleSignIn();
                },
                child: CircleBorderedBox(
                    child: Center(
                  child: ImageDisplayComponent(
                    imagePath: AppAssets.appleLogo,
                    height: 24.h,
                    width: 24.w,
                  ),
                )),
              )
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
              Text(
                AppTexts.alreadyHaveAnAccount,
                style: AppTextStyle.bodyNormalRegular,
              ),
              WidgetSpacer(
                width: 2.w,
              ),
              InkWell(
                onTap: () {
                  Get.find<AuthenticationController>().isSocialSignup.value =
                      false;
                  Get.find<AuthenticationController>().connectedWith.value =
                      AppTexts.connectedWithGoogle;
                  Get.find<AuthenticationController>().update();
                  Get.toNamed(routeLogin);
                },
                child: Text(
                  AppTexts.login,
                  style: AppTextStyle.headingsH4
                      .copyWith(color: AppColors.secondary),
                ),
              )
            ],
          )
        ],
      ),
    );
  }
}
