import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class ChangePassword extends StatelessWidget {
  ChangePassword({super.key});

  final GlobalKey<FormState>? formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(
        builder: (authenticationController) {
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
                      AppTexts.forgotPassword,
                      style: AppTextStyle.headingsH4.copyWith(fontSize: 30.sp),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.email,
                    isRequired: true,
                    capitalization: TextCapitalization.none,
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.sp, vertical: 12.sp),
                    onSaved: (value) {
                      authenticationController.updateUserLocaleModel(
                          value, UserDataEnums.email);
                    },
                    validator: (value) {
                      return emailValidator(value, "");
                    },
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
                    isRequired: true,
                    // obscure: authenticationController.showPassword.value,
                    capitalization: TextCapitalization.none,
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.sp, vertical: 12.sp),
                    // suffixSvg: authenticationController
                    //         .checkPasswordEyeIconVisibility()
                    //     ? authenticationController.showPassword.value
                    //         ? AppAssets.eyeCross
                    //         : AppAssets.eye
                    //     : null,
                    // suffixOnTap:
                    //     authenticationController.togglePasswordVisibility,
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
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.confirmPassword,
                    isRequired: true,
                    obscure: !authenticationController.showConfirmPassword.value,
                    capitalization: TextCapitalization.none,
                    contentPadding: EdgeInsets.symmetric(
                        horizontal: 12.sp, vertical: 12.sp),
                    suffixSvg: authenticationController
                            .checkConfirmPasswordEyeIconVisibility()
                        ? authenticationController.showConfirmPassword.value
                            ? AppAssets.eyeCross
                            : AppAssets.eye
                        : null,
                    suffixOnTap: authenticationController
                        .toggleConfirmPasswordVisibility,
                    onSaved: (value) {
                      authenticationController.updateUserLocaleModel(
                          value, UserDataEnums.confirmPassword);
                    },
                    validator: (value) {
                      if (authenticationController
                              .userLocaleModel.value.password !=
                          authenticationController
                              .userLocaleModel.value.confirmPassword) {
                        return AppTexts.notMatched;
                      } else {
                        return passwordValidator(value, "");
                      }
                    },
                    onChanged: (value) {
                      authenticationController.updateUserLocaleModel(
                          value, UserDataEnums.confirmPassword);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 24.h,
                ),
                SizedBox(
                  width: double.infinity,
                  child: MainButton(
                    onTap: () {
                      if (formKey!.currentState!.validate()) {
                        formKey!.currentState?.save();
                      }
                    },
                    isActive:
                        authenticationController.isChangePasswordButtonActive(),
                    title: AppTexts.resetPassword,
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
