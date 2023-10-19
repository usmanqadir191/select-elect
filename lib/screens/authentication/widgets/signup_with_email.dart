import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/buttons/checkbox_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class EmailSignUpWidget extends StatelessWidget {
  final GlobalKey<FormState> emailFormKey;

  const EmailSignUpWidget({Key? key, required this.emailFormKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(builder: (authenticationController) {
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
                autoFocused: true,
                hintText: "John",
                textInputAction: TextInputAction.next,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.fName);
                },
                validator: (value) {
                  return simpleValidator(value, null);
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
                hintText: "Doe",
                textInputAction: TextInputAction.next,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.lName);
                },
                validator: (value) {
                  return simpleValidator(value!, null);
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
                textInputAction: TextInputAction.next,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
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
                hintText: "••••••",
                helperText: AppTexts.passwordLength,
                textInputAction: TextInputAction.done,
                obscure: authenticationController.checkPasswordEyeIconVisibility(),
                capitalization: TextCapitalization.none,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.password);
                },
                validator: (value) {
                  return passwordValidator(value, null);
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.password);
                },
                filled: false),

            Padding(
              padding: EdgeInsets.only(top: 16.h, bottom: 8.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CommonCheckboxButton(
                    onTap: () {
                      authenticationController.toggleAgeFactorCheck();
                    },
                    svg: AppAssets.check,
                    showBorder: authenticationController
                                .userLocaleModel.value.isAgeFactorChecked ==
                            true
                        ? false
                        : true,
                    fillColor: authenticationController
                                .userLocaleModel.value.isAgeFactorChecked ==
                            true
                        ? AppColors.primary
                        : Colors.transparent,
                    boxShape: BoxShape.circle,
                    splashRadius: 20,
                    height: 24.h,
                    width: 24.w,
                  ),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  GestureDetector(
                    onTap: () {
                      authenticationController.toggleAgeFactorCheck();
                    },
                    child: Text(
                      AppTexts.iAm18Years,
                      style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
                    ),
                  ),
                ],
              ),
            ),

            Padding(
              padding: EdgeInsets.only(top: 8.h, bottom: 0.h),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  CommonCheckboxButton(
                    onTap: () {
                      authenticationController.toggleTermsChecked();
                    },
                    svg: AppAssets.check,
                    showBorder:
                        authenticationController.userLocaleModel.value.isTermsChecked ==
                                true
                            ? false
                            : true,
                    fillColor:
                        authenticationController.userLocaleModel.value.isTermsChecked ==
                                true
                            ? AppColors.primary
                            : Colors.transparent,
                    boxShape: BoxShape.circle,
                    splashRadius: 20,
                    height: 24.h,
                    width: 24.w,
                  ),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  GestureDetector(
                    onTap: () {
                      authenticationController.toggleTermsChecked();
                    },
                    child: RichText(
                        text: TextSpan(
                            text: "${AppTexts.iAgreeTo}  ",
                            style:
                                AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
                            children: [
                          TextSpan(
                            text: AppTexts.termsAndConditions,
                            recognizer: TapGestureRecognizer()
                              ..onTap = () {
                                Get.toNamed(routeTermsCondition);
                              },
                            style: AppTextStyle.bodyNormalRegular.copyWith(
                                fontSize: 16.sp, decoration: TextDecoration.underline),
                          )
                        ])),
                  ),
                ],
              ),
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                isActive: authenticationController.isEmailSignUpButtonActive(),
                onTap: () {
                  FocusScope.of(context).unfocus();
                  if (emailFormKey.currentState!.validate()) {
                    emailFormKey.currentState!.save();
                    Get.find<AuthApiController>()
                        .signUpWithEmail(authenticationController.userLocaleModel.value);
                  }
                },
                title: AppTexts.createMyAccount,
                textColor: AppColors.white,
              ),
            ),
          ],
        ),
      );
    });
  }
}
