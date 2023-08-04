import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/authentication/widgets/email_phone_swapping.dart';
import 'package:select_elect/screens/authentication/widgets/login_with_email.dart';
import 'package:select_elect/screens/authentication/widgets/login_with_phone.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class LoginScreen extends StatelessWidget {
  final GlobalKey<FormState> emailFormKey = GlobalKey();
  final GlobalKey<FormState> phoneFormKey = GlobalKey();

  LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(
        builder: (authenticationController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
        ),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      AppTexts.login,
                      style: AppTextStyle.headingsH4.copyWith(fontSize: 32.sp),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                EmailPhoneSwapping(
                  isEmailSelected:
                      authenticationController.isEmailSelected.value,
                  onEmailTap: () {
                    authenticationController.isEmailSelected.value = true;
                    authenticationController.update();
                  },
                  onPhoneTap: () {
                    authenticationController.isEmailSelected.value = false;
                    authenticationController.update();
                  },
                ),
                if (authenticationController.isEmailSelected.value)
                  EmailLoginWidget(
                    emailFormKey: emailFormKey,
                  )
                else
                  PhoneLoginWidget(
                    phoneFormKey: phoneFormKey,
                  ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      AppTexts.notHaveAnAccount,
                      style: AppTextStyle.bodyNormalRegular,
                    ),
                    WidgetSpacer(
                      width: 2.w,
                    ),
                    InkWell(
                      onTap: () {
                        Get.find<AuthenticationController>()
                            .isSocialSignup
                            .value = false;
                        Get.find<AuthenticationController>().update();
                        Get.toNamed(routeSignUp);
                      },
                      child: Text(
                        AppTexts.signUp,
                        style: AppTextStyle.bodyNormalBold
                            .copyWith(color: AppColors.secondary500),
                      ),
                    )
                  ],
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
