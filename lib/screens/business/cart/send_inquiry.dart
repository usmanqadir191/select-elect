import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class SendInquiry extends StatelessWidget {
  const SendInquiry({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(title: AppTexts.sendInquiry, centerTitle: false),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          children: [
            CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.name,
              hintText: "John doe",
              autoFocused: false,
              readOnly: true,
              textInputAction: TextInputAction.next,
              capitalization: TextCapitalization.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              onSaved: (value) {},
              validator: (value) {
                return null;
              },
              // onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
              onChanged: (value) {
                // authenticationController.updateUserLocaleModel(
                //     value, UserDataEnums.email);
              },
              filled: true,
              fillColor: AppColors.generalDisabled,
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.email,
              hintText: "John doe",
              autoFocused: false,
              readOnly: true,
              textInputAction: TextInputAction.next,
              capitalization: TextCapitalization.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              onSaved: (value) {},
              validator: (value) {
                return emailValidator(value, null);
              },
              // onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
              onChanged: (value) {
                // authenticationController.updateUserLocaleModel(
                //     value, UserDataEnums.email);
              },
              filled: true,
              fillColor: AppColors.generalDisabled,
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            PhoneFieldWidgets.phoneFieldLabel(
                labelText: AppTexts.phoneNumber, isRequired: false),
            WidgetSpacer(
              height: 6.h,
            ),
            IntlPhoneField(
              disableLengthCheck: true,
              decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
              autofocus: false,
              textInputAction: TextInputAction.done,
              pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
              inputFormatters: phoneInputFormatters(),
              dropdownDecoration: PhoneFieldWidgets.phoneFieldBoxDecoration(),
              validator: (value) {
                return phoneValidator(value?.completeNumber, null);
              },
              onChanged: (value) {},
              onSaved: (value) {},
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.note,
              hintText: AppTexts.anyThingYourLikeToSay,
              autoFocused: false,
              textInputAction: TextInputAction.next,
              capitalization: TextCapitalization.none,
              contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              onSaved: (value) {},
              maxLines: 6,
              minLines: 5,
              validator: (value) {
                return emailValidator(value, null);
              },
              // onFieldSubmit: (_) => FocusScope.of(context).nextFocus(),
              onChanged: (value) {},
              filled: false,
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            MainButton(
              title: AppTexts.submit,
              isActive: true,
              onTap: () {
                // Get.toNamed(routeSendInquiry);

                ///TODO of Continue
              },
            ),
          ],
        ),
      ),
    );
  }
}
