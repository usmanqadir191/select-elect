import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/authentication/widgets/email_phone_swapping.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isEmailSelected = true;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(
          showBackButton: true,
          onLeadingTap: () {
            Get.offNamed(Get.previousRoute);
          }),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 20.w),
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
                  style: AppTextStyle.headingsH4.copyWith(fontSize: 30.sp),
                ),
              ],
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            EmailPhoneSwapping(
              isEmailSelected: isEmailSelected,
              onEmailTap: () {
                isEmailSelected = true;
                setState(() {});
              },
              onPhoneTap: () {
                isEmailSelected = false;
                setState(() {});
              },
            ),
            if (isEmailSelected)
              const EmailLoginWidget()
            else
              const PhoneLoginWidget(),
            WidgetSpacer(
              height: 16.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  AppTexts.notHaveAnAccount,
                  style: AppTextStyle.bodyNormalRegular,
                ),
                WidgetSpacer(
                  width: 2.w,
                ),
                InkWell(
                  onTap: () {
                    Get.toNamed(routeSignUp,
                        arguments: [isEmailSelected ? true : false]);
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
    );
  }
}

///email login widget
class EmailLoginWidget extends StatelessWidget {
  const EmailLoginWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        WidgetSpacer(
          height: 24.h,
        ),
        CommonTextFieldNewWithLabel(
            outerLabelText: AppTexts.email,
            hintText: AppTexts.emailHintText,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            onSaved: (value) {
              ///TODO of email on saved
            },
            validator: (value) {
              emailValidator(value, "Email is required");
            },
            filled: false),
        WidgetSpacer(
          height: 16.sp,
        ),
        CommonTextFieldNewWithLabel(
            outerLabelText: AppTexts.password,
            contentPadding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            onSaved: (value) {
              ///TODO of password on saved
            },
            validator: (value) {
              passwordValidator(value, "");
            },
            filled: false),
        WidgetSpacer(
          height: 16.h,
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.start,
          children: [
            Text(
              AppTexts.forgotPassword,
              style:
                  AppTextStyle.bodySmallBold.copyWith(color: AppColors.primary),
            )
          ],
        ),
        WidgetSpacer(
          height: 24.h,
        ),
        MainButton(
          onTap: () {
            Get.toNamed(routeDashboard);
          },
          isActive: true,
          title: AppTexts.login,
          textColor: AppColors.white,
        ),
      ],
    );
  }
}

///phone login widget
///
class PhoneLoginWidget extends StatelessWidget {
  const PhoneLoginWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        WidgetSpacer(
          height: 24.h,
        ),
        IntlPhoneField(
          disableLengthCheck: true,
          decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
        ),
        WidgetSpacer(
          height: 24.h,
        ),
        MainButton(
          isActive: true,
          onTap: () {
            Get.toNamed(routeOTP);
          },
          title: AppTexts.continueText,
          textColor: AppColors.white,
        ),
      ],
    );
  }
}
