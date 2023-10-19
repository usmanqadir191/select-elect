import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/screens/components/buttons/checkbox_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class PhoneSignUpWidget extends StatelessWidget {
  final GlobalKey<FormState> phoneFormKey;

  const PhoneSignUpWidget({Key? key, required this.phoneFormKey}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(builder: (authenticationController) {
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
                autoFocused: true,
                hintText: "John",
                textInputAction: TextInputAction.next,
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.fName);
                },
                validator: (value) {
                  return simpleValidator(value!, null);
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
                hintText: "Doe",
                textInputAction: TextInputAction.next,
                contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 10.h),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.lName);
                },
                validator: (value) {
                  return simpleValidator(value, null);
                },
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.lName);
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),

            ///phone field
            ///
            PhoneFieldWidgets.phoneFieldLabel(
                labelText: AppTexts.phoneNumber, isRequired: true),
            WidgetSpacer(
              height: 6.h,
            ),
            IntlPhoneField(
              disableLengthCheck: true,
              textInputAction: TextInputAction.done,
              pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
              keyboardType: TextInputType.number,
              inputFormatters: phoneInputFormatters(),
              decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
              validator: (value) {
                return phoneValidator(value?.completeNumber, null);
              },
              onChanged: (value) {
                authenticationController.updateUserLocaleModel(
                    value.completeNumber, UserDataEnums.phone);
              },
              onSaved: (value) {
                authenticationController.updateUserLocaleModel(
                    value?.completeNumber, UserDataEnums.phone);
              },
            ),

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
                      style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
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

            ///
            SizedBox(
              width: double.infinity,
              child: MainButton(
                isActive: authenticationController.isPhoneSignUpButtonActive(),
                onTap: () async {
                  if (phoneFormKey.currentState!.validate()) {
                    FocusScope.of(context).unfocus();
                    phoneFormKey.currentState!.save();
                    GeneralResponseModel? generalResponseModel =
                        await Get.find<AuthApiController>().isPhoneSignedUp(
                            authenticationController.userLocaleModel.value);
                    if (generalResponseModel?.status?.success == true &&
                        (generalResponseModel?.status?.message
                                ?.contains("is registered") ??
                            false)) {
                    } else {
                      authenticationController.sendOTPToPhone(
                          authenticationController.userLocaleModel.value.phone!,
                          isLogin: false);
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
