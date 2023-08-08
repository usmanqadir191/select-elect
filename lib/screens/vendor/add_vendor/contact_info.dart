import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddVendorContactInfoScreen extends StatelessWidget {
  final bool? showAppBar;
  const AddVendorContactInfoScreen({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
              )
            : null,
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetSpacer(
                height: 8.h,
              ),
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Text(
                    AppTexts.contactInfo,
                    style: AppTextStyle.headingsH5,
                  ),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.officialSite,
                  isRequired: false,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO of politician prefix on saved
                  },
                  validator: (value) {
                    ///TODO of politician prefix validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO of politician prefix on changed
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.facebookLink,
                  isRequired: false,
                  prefixSvg: AppAssets.fbIconWithoutCircle,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO of politician prefix on saved
                  },
                  validator: (value) {
                    ///TODO of politician prefix validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO of politician prefix on changed
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.twitterLink,
                  isRequired: false,
                  prefixSvg: AppAssets.twitterIcon,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO of politician prefix on saved
                  },
                  validator: (value) {
                    ///TODO of politician prefix validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO of politician prefix on changed
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.linkedInLink,
                  isRequired: false,
                  prefixSvg: AppAssets.linkedIcon,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO of politician prefix on saved
                  },
                  validator: (value) {
                    ///TODO of politician prefix validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO of politician prefix on changed
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.youTubeLink,
                  isRequired: false,
                  prefixSvg: AppAssets.youtubeSvG,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO of politician prefix on saved
                  },
                  validator: (value) {
                    ///TODO of politician prefix validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO of politician prefix on changed
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.emails,
                  isRequired: false,
                  suffixSvg: AppAssets.delete,
                  contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO of politician prefix on saved
                  },
                  validator: (value) {
                    ///TODO of politician prefix validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO of politician prefix on changed
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              PhoneFieldWidgets.phoneFieldLabel(labelText: AppTexts.phoneNumbers),
              WidgetSpacer(
                height: 8.h,
              ),
              IntlPhoneField(
                disableLengthCheck: true,
                pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                keyboardType: TextInputType.number,
                inputFormatters: phoneInputFormatters(),
                decoration: PhoneFieldWidgets.phoneFieldInputDecoration(
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h)),
                validator: (value) {
                  return phoneValidator(value?.number, null);
                },
                onChanged: (value) {
                  ///TODO of phone number on changed
                },
                onSaved: (value) {
                  ///TODO fo phone number on saved
                },
              ),
              WidgetSpacer(
                height: Platform.isIOS ? 32 : 16.h,
              ),
            ],
          ),
        ),
      );
    });
  }
}
