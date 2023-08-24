import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class EditUserDetail extends StatelessWidget {
  const EditUserDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppTexts.editDetails,
              style: AppTextStyle.headingsH4.copyWith(fontSize: 32.sp),
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.firstName,
                hintText: "",
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  ///TODO of email on saved
                },
                validator: (value) {
                  ///TODO fo edit user first name
                  return null;
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.lastName,
                hintText: "",
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  ///TODO of email on saved
                },
                validator: (value) {
                  ///TODO of edit user last name
                  return null;
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.dateOfBirth,
                hintText: "",
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  ///TODO of email on saved
                },
                suffixSvg: AppAssets.calender,
                validator: (value) {
                  ///TODO fo edit user DOB
                  return null;
                  // return simpleValidator(value, null);
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.streetAddress,
                hintText: "",
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  ///TODO of email on saved
                },
                suffixSvg: AppAssets.marker,
                validator: (value) {
                  ///TODO of edit user's street address validator
                  return null;
                },
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              label: AppTexts.partyAffiliation,
              //padding: EdgeInsets.only(top: 12.h),
              items: items
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular
                              .copyWith(fontSize: 16.sp),
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              value: "2020",
              onChanged: (dynamic value) {
                return null;
              },
            ),
            PhoneFieldWidgets.phoneFieldLabel(labelText: AppTexts.gender),
            WidgetSpacer(
              height: 8.h,
            ),
            CommonRadioTile(
                selectedValue: "Male",
                radioButtonValue: AppTexts.male,
                isImageRequired: false,
                onPressed: () {
                  // politiciansController.updateGenderSelection(AppTexts.male);
                  // politiciansController.addUpPoliticianOfficialInfo(
                  //     AppTexts.male, PoliticianOfficialInfoEnums.gender);
                }),
            WidgetSpacer(
              height: 8.h,
            ),
            CommonRadioTile(
                selectedValue: "",
                radioButtonValue: AppTexts.female,
                isImageRequired: false,
                onPressed: () {
                  // politiciansController.updateGenderSelection(AppTexts.female);
                  // politiciansController.addUpPoliticianOfficialInfo(
                  //     AppTexts.female, PoliticianOfficialInfoEnums.gender);
                }),
            WidgetSpacer(
              height: 8.h,
            ),
            CommonRadioTile(
                selectedValue: "",
                radioButtonValue: AppTexts.other,
                isImageRequired: false,
                onPressed: () {
                  // politiciansController.updateGenderSelection(AppTexts.other);
                  // politiciansController.addUpPoliticianOfficialInfo(
                  //     AppTexts.other, PoliticianOfficialInfoEnums.gender);
                }),
            WidgetSpacer(
              height: 24.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                title: AppTexts.update,
                isActive: true,
                titleStyle: AppTextStyle.bodyNormalBold
                    .copyWith(fontSize: 16.sp, color: AppColors.background),
                onTap: () {
                  //Get.toNamed(routeHomeBallotResult);
                },
              ),
            ),
            WidgetSpacer(
              height: Platform.isIOS ? 42.h : 24.h,
            ),
          ],
        ),
      ),
    );
  }
}
