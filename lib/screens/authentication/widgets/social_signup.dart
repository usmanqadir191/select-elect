import 'package:flutter/gestures.dart';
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
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/buttons/checkbox_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';
import 'package:select_elect/utils/extra_function.dart';

class SocialSignUpWidget extends StatelessWidget {
  final GlobalKey<FormState> emailFormKey;

  const SocialSignUpWidget({Key? key, required this.emailFormKey}) : super(key: key);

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
            Container(
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
              decoration: BoxDecoration(
                color: AppColors.primary100,
                borderRadius: BorderRadius.circular(kBorderRadius8),
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  UserAvatar(
                    radius: 20.r,
                    imagePath: authenticationController.userLocaleModel.value.imagePath,
                    errorText: getFirstLetterOfNames(
                        authenticationController.userLocaleModel.value.firstName ?? "",
                        authenticationController.userLocaleModel.value.lastName ?? ""),
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        authenticationController.connectedWith.value,
                        style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
                      ),
                      Text(
                        "${authenticationController.userLocaleModel.value.firstName ?? ""} ${authenticationController.userLocaleModel.value.lastName ?? ""}"
                        "",
                        style: AppTextStyle.bodySmallRegular
                            .copyWith(color: AppColors.generalSecondary, fontSize: 14.sp),
                      )
                    ],
                  )
                ],
              ),
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            //first name field
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.firstName,
                initialText: authenticationController.userLocaleModel.value.firstName ?? "",
                isRequired: true,
                autoFocused: true,
                textInputAction: TextInputAction.next,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(value, UserDataEnums.fName);
                },
                validator: (value) {
                  return simpleValidator(value, "");
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(value, UserDataEnums.fName);
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            //first name field
            CommonTextFieldNewWithLabel(
                initialText: authenticationController.userLocaleModel.value.lastName ?? "",
                outerLabelText: AppTexts.lastName,
                isRequired: true,
                textInputAction: TextInputAction.done,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(value, UserDataEnums.lName);
                },
                validator: (value) {
                  return simpleValidator(value!, "");
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(value, UserDataEnums.lName);
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.email,
              initialText: authenticationController.userLocaleModel.value.email ?? "",
              hintText: AppTexts.emailHintText,
              capitalization: TextCapitalization.none,
              isRequired: false,
              enabled: false,
              filled: authenticationController.userLocaleModel.value.email != null ? true : false,
              fillColor: AppColors.generalDisabled,
              contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              onSaved: (value) {
                authenticationController.updateUserLocaleModel(value, UserDataEnums.email);
              },
              onChanged: (value) {
                authenticationController.updateUserLocaleModel(value, UserDataEnums.email);
              },
              validator: (value) {
                return emailValidator(value, AppTexts.emailIsRequired);
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CommonCheckboxButton(
                  onTap: () {
                    authenticationController.toggleAgeFactorCheck();
                  },
                  svg: AppAssets.check,
                  showBorder:
                      authenticationController.userLocaleModel.value.isAgeFactorChecked == true
                          ? false
                          : true,
                  fillColor:
                      authenticationController.userLocaleModel.value.isAgeFactorChecked == true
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
                    style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                  ),
                ),
              ],
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CommonCheckboxButton(
                  onTap: () {
                    authenticationController.toggleTermsChecked();
                  },
                  svg: AppAssets.check,
                  showBorder: authenticationController.userLocaleModel.value.isTermsChecked == true
                      ? false
                      : true,
                  fillColor: authenticationController.userLocaleModel.value.isTermsChecked == true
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
                          style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
                          children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () => Get.toNamed(routeTermsCondition),
                          text: AppTexts.termsAndConditions,
                          style: AppTextStyle.bodyNormalRegular
                              .copyWith(fontSize: 16.sp, decoration: TextDecoration.underline),
                        )
                      ])),
                ),
              ],
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                isActive: authenticationController.isSocialSignUpButtonActive(),
                onTap: () {
                  FocusScope.of(context).unfocus();
                  if (emailFormKey.currentState!.validate()) {
                    emailFormKey.currentState!.save();
                    if (authenticationController.userLocaleModel.value.signUpBy == "apple") {
                      Get.find<AuthApiController>()
                          .signupWithApple(authenticationController.userLocaleModel.value);
                    } else {
                      Get.find<AuthApiController>()
                          .signUpWithGoogle(authenticationController.userLocaleModel.value);
                    }
                  }
                },
                title: AppTexts.continueText,
                textColor: AppColors.white,
              ),
            ),
          ],
        ),
      );
    });
  }
}
