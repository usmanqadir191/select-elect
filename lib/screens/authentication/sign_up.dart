import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/space_constants.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({Key? key}) : super(key: key);

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  bool isEmailSelected = true;
  final GlobalKey<FormState> emailFormKey = GlobalKey();
  final GlobalKey<FormState> phoneFormKey = GlobalKey();

  @override
  void initState() {
    super.initState();
    getArguments();
  }

  @override
  Widget build(BuildContext context) {
    ///sign up with email widget
    ///
    Widget emailSignUpWidget(
        AuthenticationController authenticationController) {
      return Form(
        key: emailFormKey,
        child: Column(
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
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.fName);
                },
                validator: (value) {
                  return simpleValidator(value, "");
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.fName);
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
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.lName);
                },
                validator: (value) {
                  return simpleValidator(value!, "");
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.lName);
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.email,
                hintText: AppTexts.emailHintText,
                capitalization: TextCapitalization.none,
                isRequired: true,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.email);
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.email);
                },
                validator: (value) {
                  return emailValidator(value, "Email is required");
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.password,
                isRequired: true,
                capitalization: TextCapitalization.none,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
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
            MainButton(
              isActive: authenticationController.isEmailSignUpButtonActive(),
              onTap: () {
                if (emailFormKey.currentState!.validate()) {
                  emailFormKey.currentState!.save();
                  Get.toNamed(routeDashboard);
                }
              },
              title: AppTexts.createMyAccount,
              textColor: AppColors.white,
            ),
          ],
        ),
      );
    }

    ///sign up with phone widget
    Widget phoneSignupWidget(
        AuthenticationController authenticationController) {
      return Form(
        key: phoneFormKey,
        child: Column(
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
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.fName);
                },
                validator: (value) {
                  return simpleValidator(value!, "");
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.fName);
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
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.lName);
                },
                validator: (value) {
                  return simpleValidator(value, "");
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.lName);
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
              pickerDialogStyle:
                  PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
              keyboardType: TextInputType.number,
              inputFormatters: phoneInputFormatters(),
              decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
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
            size25sp,
            size5sp,

            ///
            MainButton(
              isActive: authenticationController.isPhoneSignUpButtonActive(),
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
    }

    return GetBuilder<AuthenticationController>(
        builder: (authenticationController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
        ),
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
                if (isEmailSelected)
                  emailSignUpWidget(authenticationController)
                else
                  phoneSignupWidget(authenticationController),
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
    });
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
