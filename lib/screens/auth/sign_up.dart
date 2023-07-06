import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:get/get_connect/http/src/utils/utils.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/space_constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isEmailSelected = true;

  @override
  void initState() {
    super.initState();
    getArguments();
  }

  @override
  Widget build(BuildContext context) {
    ///sign up with email widget
    ///
    Widget emailSignUpWidget() {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          WidgetSpacer(
            height: 24.h,
          ),
          //first name field
          CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.firstName,
              isRequired: true,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
              onSaved: (value) {
                ///TODO of first name on saved
              },
              validator: (value) {
                validateField(value!);
              },
              filled: false),
          WidgetSpacer(
            height: 16.h,
          ),
          //first name field
          CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.lastName,
              isRequired: true,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
              onSaved: (value) {
                ///TODO of last name on saved
              },
              validator: (value) {
                validateField(value!);
              },
              filled: false),
          WidgetSpacer(
            height: 16.h,
          ),
          CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.email,
              hintText: AppTexts.emailHintText,
              isRequired: true,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
              onSaved: (value) {
                ///TODO of email on saved
              },
              validator: (value) {
                emailValidator(value, "Email is required");
              },
              filled: false),
          WidgetSpacer(
            height: 16.h,
          ),
          CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.password,
              isRequired: true,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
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
          MainButton(
            isActive: true,
            onTap: () {
              Util.verificationDialog();
            },
            title: AppTexts.createMyAccount,
            textColor: AppColors.white,
          ),
        ],
      );
    }

    ///sign up with phone widget
    Widget phoneSignupWidget() {
      return Column(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          //first name field
          CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.firstName,
              isRequired: true,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
              onSaved: (value) {
                ///TODO of first name on saved
              },
              validator: (value) {
                validateField(value!);
              },
              filled: false),
          WidgetSpacer(
            height: 16.h,
          ),
          //last name field
          CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.lastName,
              isRequired: true,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
              onSaved: (value) {
                ///TODO of last name on saved
              },
              validator: (value) {
                validateField(value!);
              },
              filled: false),
          size12sp,

          ///phone field
          ///
          PhoneFieldWidgets.phoneFieldLabel(
              labelText: AppTexts.phoneNumber, isRequired: true),
          size6sp,
          IntlPhoneField(
            disableLengthCheck: true,
            pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
            keyboardType: TextInputType.number,
            inputFormatters: phoneInputFormatters(),
            decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
          ),

          size25sp,
          size5sp,

          ///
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

    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(
          showBackButton: true,
          onLeadingTap: () {
            Get.offNamed(Get.previousRoute);
          }),
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 19.sp),
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              size8sp,
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    isEmailSelected
                        ? AppTexts.signUpWithEmail
                        : AppTexts.signUpWithPhone,
                    style: AppTextStyle.headingsH4.copyWith(fontSize: 30.sp),
                  ),
                ],
              ),
              size15sp,
              if (isEmailSelected) emailSignUpWidget() else phoneSignupWidget(),
              size17sp,
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  const Text(
                    AppTexts.alreadyHaveAnAccount,
                    style: AppTextStyle.bodyNormalRegular,
                  ),
                  sizeW2sp,
                  InkWell(
                    onTap: () {
                      Get.back();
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
  }

  ///update page state
  ///
  updateState() {
    setState(() {});
  }

  ///get arguments
  ///
  getArguments() {
    var data = Get.arguments;
    isEmailSelected = data[0];
    updateState();
  }
}
