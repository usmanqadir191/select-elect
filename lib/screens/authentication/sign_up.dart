import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/authentication/widgets/signup_with_phone.dart';
import 'package:select_elect/screens/authentication/widgets/signup_with_email.dart';
import 'package:select_elect/screens/authentication/widgets/social_signup.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class SignUpScreen extends StatelessWidget {
  final GlobalKey<FormState> emailFormKey = GlobalKey();
  final GlobalKey<FormState> phoneFormKey = GlobalKey();

  SignUpScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(builder: (authenticationController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            onLeadingTap: () {
              Get.back();
              authenticationController.userLocaleModel.value.isTermsChecked = false;
              authenticationController.userLocaleModel.value.isAgeFactorChecked = false;
            }),
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                WidgetSpacer(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      authenticationController.isSocialSignup.value
                          ? AppTexts.confirmYourDetails
                          : authenticationController.isEmailSelected.value
                              ? AppTexts.signUpWithEmail
                              : AppTexts.signUpWithPhone,
                      style: AppTextStyle.headingsH4.copyWith(fontSize: 32.sp),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                if (authenticationController.isSocialSignup.value)
                  SocialSignUpWidget(emailFormKey: emailFormKey)
                else if (authenticationController.isEmailSelected.value)
                  EmailSignUpWidget(
                    emailFormKey: emailFormKey,
                  )
                else
                  PhoneSignUpWidget(
                    phoneFormKey: phoneFormKey,
                  ),
                WidgetSpacer(
                  height: 16.h,
                ),
                if (!authenticationController.isSocialSignup.value)
                  Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        AppTexts.alreadyHaveAnAccount,
                        style: AppTextStyle.bodyNormalRegular,
                      ),
                      WidgetSpacer(width: 2.w),
                      InkWell(
                        onTap: () {
                          Get.toNamed(routeLogin);
                        },
                        child: Text(
                          AppTexts.login,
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
