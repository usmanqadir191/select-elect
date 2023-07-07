import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/authentication/widgets/email_phone_swapping.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  bool isEmailSelected = true;
  final GlobalKey<FormState> emailFormKey = GlobalKey();
  final GlobalKey<FormState> phoneFormKey = GlobalKey();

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
    });
  }
}

///email login widget
class EmailLoginWidget extends StatelessWidget {
  final GlobalKey<FormState> emailFormKey;

  const EmailLoginWidget({Key? key, required this.emailFormKey})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(
        builder: (authenticationController) {
      return Form(
        key: emailFormKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            WidgetSpacer(
              height: 24.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.email,
                hintText: AppTexts.emailHintText,
                capitalization: TextCapitalization.none,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.email);
                },
                validator: (value) {
                  return emailValidator(value, "Email is required");
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.email);
                },
                filled: false),
            WidgetSpacer(
              height: 16.sp,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.password,
                capitalization: TextCapitalization.none,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.password);
                },
                validator: (value) {
                  return passwordValidator(value, "");
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.password);
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            GestureDetector(
              onTap: () {
                Get.toNamed(routeForgotPassword);
              },
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.forgotPassword,
                    style: AppTextStyle.bodySmallBold
                        .copyWith(color: AppColors.primary),
                  )
                ],
              ),
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            MainButton(
              onTap: () {
                if (emailFormKey.currentState!.validate()) {
                  emailFormKey.currentState!.save();
                  Get.toNamed(routeDashboard);
                }
              },
              isActive: authenticationController.isEmailLoginButtonActive(),
              title: AppTexts.login,
              textColor: AppColors.white,
            ),
          ],
        ),
      );
    });
  }
}

///phone login widget
///
class PhoneLoginWidget extends StatelessWidget {
  final GlobalKey<FormState> phoneFormKey;

  PhoneLoginWidget({Key? key, required this.phoneFormKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(
        builder: (authenticationController) {
      return Form(
        key: phoneFormKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            WidgetSpacer(
              height: 24.h,
            ),
            IntlPhoneField(
              disableLengthCheck: true,
              decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
              pickerDialogStyle:
                  PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
              inputFormatters: phoneInputFormatters(),
              dropdownDecoration: PhoneFieldWidgets.phoneFieldBoxDecoration(),
              validator: (value) {
                return phoneValidator(value?.number, "");
              },
              onChanged: (value) {
                authenticationController.updateUserLocaleModel(
                    value.number, UserDataEnums.phone);
              },
              onSaved: (value) {
                authenticationController.updateUserLocaleModel(
                    value?.number, UserDataEnums.phone);
              },
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            MainButton(
              isActive: authenticationController.isPhoneLoginButtonActive(),
              onTap: () {
                if (phoneFormKey.currentState!.validate()) {
                  phoneFormKey.currentState!.save();
                  Get.toNamed(routeOTP);
                }
              },
              title: AppTexts.continueText,
              textColor: AppColors.white,
            ),
          ],
        ),
      );
    });
  }
}
