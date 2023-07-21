import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticianOfficialInfo extends StatelessWidget {
  final bool? showAppBar;

  const PoliticianOfficialInfo({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
              )
            : null,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                WidgetSpacer(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      AppTexts.officialInformation,
                      style: AppTextStyle.headingsH5
                          .copyWith(fontSize: 24.sp, height: 1.6),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.about,
                    hintText: AppTexts.message,
                    isRequired: true,
                    minLines: 8,
                    maxLines: 15,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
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
                //first name field
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.email,
                    isRequired: false,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      ///TODO of politician email on saved
                    },
                    validator: (value) {
                      ///TODO of politician email validator
                      return null;
                    },
                    onChanged: (value) {
                      ///TODO of politician email on changed
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.dateOfBirth,
                  capitalization: TextCapitalization.none,
                  isRequired: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO of politician date of birth on saved
                  },
                  onChanged: (value) {
                    ///TODO of politician date of birth on changed
                  },
                  validator: (value) {
                    ///TODO of politician date of birth validator
                    return null;
                  },
                  filled: false,
                  suffixSvg: AppAssets.calender,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                PhoneFieldWidgets.phoneFieldLabel(),
                WidgetSpacer(
                  height: 8.h,
                ),
                IntlPhoneField(
                  disableLengthCheck: true,
                  pickerDialogStyle:
                      PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                  keyboardType: TextInputType.number,
                  inputFormatters: phoneInputFormatters(),
                  decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
                  validator: (value) {
                    return phoneValidator(value?.number, "");
                  },
                  onChanged: (value) {
                    ///TODO of phone number on changed
                  },
                  onSaved: (value) {
                    ///TODO fo phone number on saved
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.streetAddress,
                  isRequired: false,
                  capitalization: TextCapitalization.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO fo politician suffix name on saved
                  },
                  validator: (value) {
                    ///TODO fo politician suffix name validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO fo politician suffix name on changed
                  },
                  filled: false,
                  suffixSvg: AppAssets.marker,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                PhoneFieldWidgets.phoneFieldLabel(labelText: AppTexts.gender),
                WidgetSpacer(
                  height: 8.h,
                ),
                CommonRadioTile(
                    selectedValue: politiciansController.gender.value,
                    radioButtonValue: AppTexts.male,
                    isImageRequired: false,
                    onPressed: () {
                      politiciansController
                          .updateGenderSelection(AppTexts.male);
                    }),
                WidgetSpacer(
                  height: 8.h,
                ),
                CommonRadioTile(
                    selectedValue: politiciansController.gender.value,
                    radioButtonValue: AppTexts.female,
                    isImageRequired: false,
                    onPressed: () {
                      politiciansController
                          .updateGenderSelection(AppTexts.female);
                    }),
                WidgetSpacer(
                  height: 8.h,
                ),
                CommonRadioTile(
                    selectedValue: politiciansController.gender.value,
                    radioButtonValue: AppTexts.other,
                    isImageRequired: false,
                    onPressed: () {
                      politiciansController
                          .updateGenderSelection(AppTexts.other);
                    }),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.officialSite,
                  isRequired: false,
                  capitalization: TextCapitalization.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO fo politician suffix name on saved
                  },
                  validator: (value) {
                    ///TODO fo politician suffix name validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO fo politician suffix name on changed
                  },
                  filled: false,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.facebookLink,
                  isRequired: false,
                  capitalization: TextCapitalization.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO fo politician suffix name on saved
                  },
                  validator: (value) {
                    ///TODO fo politician suffix name validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO fo politician suffix name on changed
                  },
                  filled: false,
                  prefixSvg: AppAssets.fbIconWithoutCircle,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.twitterLink,
                  isRequired: false,
                  capitalization: TextCapitalization.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO fo politician suffix name on saved
                  },
                  validator: (value) {
                    ///TODO fo politician suffix name validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO fo politician suffix name on changed
                  },
                  filled: false,
                  prefixSvg: AppAssets.twitterIcon,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.linkedInLink,
                  isRequired: false,
                  capitalization: TextCapitalization.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO fo politician suffix name on saved
                  },
                  validator: (value) {
                    ///TODO fo politician suffix name validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO fo politician suffix name on changed
                  },
                  filled: false,
                  prefixSvg: AppAssets.linkedIcon,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.youTubeLink,
                  isRequired: false,
                  capitalization: TextCapitalization.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO fo politician suffix name on saved
                  },
                  validator: (value) {
                    ///TODO fo politician suffix name validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO fo politician suffix name on changed
                  },
                  filled: false,
                  prefixWidget: Padding(
                    padding: EdgeInsets.symmetric(horizontal: 8.w),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        ImageDisplayComponent(
                          imagePath: AppAssets.youtubeIcon,
                          fit: BoxFit.contain,
                          height: 16.h,
                          width: 25.w,
                        ),
                      ],
                    ),
                  ),
                ),
                WidgetSpacer(
                  height: 40.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
