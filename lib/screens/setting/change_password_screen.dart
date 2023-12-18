import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class ChangePasswordScreen extends StatelessWidget {
  ChangePasswordScreen({super.key});
  final GlobalKey<FormState>? formKey = GlobalKey();
  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(builder: (authController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
          showBackButton: true,
        ),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: Form(
            key: formKey,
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
                      AppTexts.changePassword,
                      style: AppTextStyle.headingsH4.copyWith(fontSize: 30.sp),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.currentPassword,
                    isRequired: true,
                    autoFocused: true,
                    textInputAction: TextInputAction.next,
                    obscure: authController.checkCurrentPasswordEyeIconVisibility(),
                    capitalization: TextCapitalization.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                    onSaved: (value) {
                      authController.updateUserLocaleModel(value, UserDataEnums.currentPassword);
                    },
                    validator: (value) {
                      return passwordValidator(value, "");
                    },
                    onChanged: (value) {
                      authController.updateUserLocaleModel(value, UserDataEnums.currentPassword);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.newPassword,
                    isRequired: true,
                    autoFocused: true,
                    textInputAction: TextInputAction.next,
                    obscure: authController.checkPasswordEyeIconVisibility(),
                    capitalization: TextCapitalization.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                    onSaved: (value) {
                      authController.updateUserLocaleModel(value, UserDataEnums.password);
                    },
                    validator: (value) {
                      return passwordValidator(value, "");
                    },
                    onChanged: (value) {
                      authController.updateUserLocaleModel(value, UserDataEnums.password);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.confirmPassword,
                    isRequired: true,
                    textInputAction: TextInputAction.done,
                    obscure: authController.checkConfirmPasswordEyeIconVisibility(),
                    capitalization: TextCapitalization.none,
                    contentPadding: EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                    onSaved: (value) {
                      authController.updateUserLocaleModel(value, UserDataEnums.confirmPassword);
                    },
                    validator: (value) {
                      if (authController.userLocaleModel.value.password !=
                          authController.userLocaleModel.value.confirmPassword) {
                        return AppTexts.notMatchedPassword;
                      } else {
                        return passwordValidator(value, "");
                      }
                    },
                    onChanged: (value) {
                      authController.updateUserLocaleModel(value, UserDataEnums.confirmPassword);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 24.h,
                ),
                SizedBox(
                  width: double.infinity,
                  child: MainButton(
                    onTap: () {
                      FocusScope.of(context).unfocus();
                      if (formKey!.currentState!.validate()) {
                        formKey!.currentState?.save();
                        Get.find<AuthApiController>()
                            .changePasswordFromAccountRequest(authController.userLocaleModel.value);
                      }
                    },
                    isActive: true,
                    title: AppTexts.updatePassword,
                    textColor: AppColors.white,
                  ),
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
