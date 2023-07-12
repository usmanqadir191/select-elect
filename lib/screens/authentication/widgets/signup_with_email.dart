import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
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
import 'package:select_elect/utils/extra_function.dart';

class EmailSignUpWidget extends StatelessWidget {
  final GlobalKey<FormState> emailFormKey;

  const EmailSignUpWidget({Key? key, required this.emailFormKey})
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
            SizedBox(
              width: double.infinity,
              child: MainButton(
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
            ),
          ],
        ),
      );
    });
  }
}
