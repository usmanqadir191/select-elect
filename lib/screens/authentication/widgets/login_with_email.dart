import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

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
                autoFocused: true,
                textInputAction: TextInputAction.next,
                capitalization: TextCapitalization.none,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                onSaved: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.email);
                },
                validator: (value) {
                  return emailValidator(value, null);
                },
                onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
                onChanged: (value) {
                  authenticationController.updateUserLocaleModel(
                      value, UserDataEnums.email);
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.password,
                capitalization: TextCapitalization.none,
                textInputAction: TextInputAction.done,
                obscure:
                    authenticationController.checkPasswordEyeIconVisibility(),
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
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
            SizedBox(
              width: double.infinity,
              child: MainButton(
                onTap: () {
                  FocusScope.of(context).unfocus();
                  if (emailFormKey.currentState!.validate()) {
                    emailFormKey.currentState!.save();
                    Get.find<AuthApiController>().loginWithEmail(
                        authenticationController.userLocaleModel.value);
                  }
                },
                isActive: authenticationController.isEmailLoginButtonActive(),
                title: AppTexts.login,
                textColor: AppColors.white,
              ),
            ),
          ],
        ),
      );
    });
  }
}
