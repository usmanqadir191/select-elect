import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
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
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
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
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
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
              height: 12.h,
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
              pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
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
            WidgetSpacer(
              height: 16.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                CommonIconButton(
                  onTap: () {},
                  svg: AppAssets.check,
                  showBorder: false,
                  fillColor: AppColors.primary,
                  boxShape: BoxShape.circle,
                  height: 24.h,
                  width: 24.w,
                  iconSize: 12,
                ),
                WidgetSpacer(
                  width: 8.w,
                ),
                Text(
                  AppTexts.iAm18Years,
                  style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                ),
              ],
            ),
            WidgetSpacer(
              height: 24.h,
            ),

            ///
            SizedBox(
              width: double.infinity,
              child: MainButton(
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
            ),
          ],
        ),
      );
    });
  }
}
