import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

///phone login widget
///
class PhoneLoginWidget extends StatelessWidget {
  final GlobalKey<FormState> phoneFormKey;

  const PhoneLoginWidget({Key? key, required this.phoneFormKey})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<AuthenticationController>(
        builder: (authenticationController) {
      return Form(
        key: phoneFormKey,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            WidgetSpacer(
              height: 24.h,
            ),
            IntlPhoneField(
              disableLengthCheck: true,
              decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
              pickerDialogStyle:
                  PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
              inputFormatters: phoneInputFormatters(),
              dropdownDecoration: PhoneFieldWidgets.phoneFieldBoxDecoration(),
              validator: (value) {
                return phoneValidator(value?.number, "");
              },
              onChanged: (value) {
                authenticationController.updateUserLocaleModel(
                    value.number, UserDataEnums.phone);
              },
              onSaved: (value) {
                authenticationController.updateUserLocaleModel(
                    value?.completeNumber, UserDataEnums.phone);
              },
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                isActive: authenticationController.isPhoneLoginButtonActive(),
                onTap: () {
                  if (phoneFormKey.currentState!.validate()) {
                    phoneFormKey.currentState!.save();
                    authenticationController.sendOTPToPhone(
                        authenticationController.userLocaleModel.value.phone!);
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
