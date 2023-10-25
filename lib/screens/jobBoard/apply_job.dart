import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/ad_media_placeholder.dart';
import 'package:select_elect/screens/components/add_more_widget.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class ApplyForJob extends StatelessWidget {
  const ApplyForJob({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.white,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppTexts.applyJob,
              style: AppTextStyle.headingsH5,
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.firstName,
                isRequired: true,
                hintText: "John",
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {},
                validator: (value) {
                  return null;
                },
                onChanged: (value) {},
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.lastName,
                isRequired: true,
                hintText: "Doe",
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {},
                validator: (value) {
                  return null;
                },
                onChanged: (value) {},
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.email,
                isRequired: true,
                hintText: "e.g. johndoe@gmail.com",
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {},
                validator: (value) {
                  return null;
                },
                onChanged: (value) {},
                filled: false),
            WidgetSpacer(
              height: 16.h,
            ),
            Row(
              children: [
                Text(
                  AppTexts.phoneNumber,
                  style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                ),
                Text(
                  "*",
                  style: AppTextStyle.bodySmallMedium.copyWith(
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            IntlPhoneField(
              disableLengthCheck: true,
              decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
              autofocus: true,
              textInputAction: TextInputAction.done,
              pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
              inputFormatters: phoneInputFormatters(),
              dropdownDecoration: PhoneFieldWidgets.phoneFieldBoxDecoration(),
              validator: (value) {
                return phoneValidator(value?.completeNumber, null);
              },
              onChanged: (value) {
                // authenticationController.updateUserLocaleModel(
                //     value.number, UserDataEnums.phone);
              },
              onSaved: (value) {
                // authenticationController.updateUserLocaleModel(
                //     value?.completeNumber, UserDataEnums.phone);
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
              label: AppTexts.state,
              isRequired: true,
              hintText: Text(
                "e.g. Lawrence",
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: stats
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {},
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
              label: AppTexts.city,
              isRequired: true,
              hintText: Text(
                "e.g. Kansas",
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items: stats
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular,
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              onChanged: (dynamic value) {},
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Text(
              AppTexts.education,
              style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            AddMoreWidget(
              onPressed: () {
                Util.jobAddEducation();
              },
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 0.w),
              title: AppTexts.addExperience,
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Text(
              AppTexts.experience,
              style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            AddMoreWidget(
              onPressed: () {
                Util.jobAddExperience();
              },
              padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 0.w),
              title: AppTexts.addExperience,
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Row(
              children: [
                Text(
                  AppTexts.cvResume,
                  style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                ),
                Text(
                  "*",
                  style: AppTextStyle.bodySmallMedium.copyWith(
                    color: AppColors.secondary,
                  ),
                ),
              ],
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            AddMediaPlaceholder(
              onPressed: () async {
                pickFile();
              },
              height: 160.h,
              width: 358.w,
              isAddMore: false,
              iconPath: AppAssets.add,
              textStyle: AppTextStyle.bodySmallRegular
                  .copyWith(color: AppColors.generalSecondary),
              iconColor: AppColors.primary700,
              title: AppTexts.cvMediaTitle,
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                title: AppTexts.apply,
                isActive: true,
                textColor: AppColors.white,
                onTap: () {
                  // Get.toNamed(routePostSuccess);
                },
              ),
            ),
            WidgetSpacer(
              height: Platform.isIOS ? 48.h : 24.h,
            ),
          ],
        ),
      ),
    );
  }
}
