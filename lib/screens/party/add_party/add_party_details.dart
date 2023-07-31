import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class AddPartyDetailScreen extends StatelessWidget {
  final bool? showAppBar;
  const AddPartyDetailScreen({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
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
          children: [
            WidgetSpacer(
              height: 8.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                Text(
                  AppTexts.partyDetails,
                  style: AppTextStyle.headingsH5,
                ),
              ],
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.partyName,
                isRequired: true,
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
                outerLabelText: AppTexts.addPartyAffiliation,
                isRequired: true,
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
                outerLabelText: AppTexts.partyLevel,
                isRequired: true,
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
                outerLabelText: AppTexts.stateName,
                isRequired: true,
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
                outerLabelText: AppTexts.countryName,
                isRequired: true,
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
                outerLabelText: AppTexts.about,
                isRequired: false,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                minLines: 5,
                maxLines: 5,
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
                outerLabelText: AppTexts.partyPosition,
                isRequired: false,
                minLines: 4,
                maxLines: 4,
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
                outerLabelText: AppTexts.ideology,
                isRequired: false,
                minLines: 5,
                maxLines: 5,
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
                outerLabelText: AppTexts.spectrum,
                isRequired: false,
                minLines: 5,
                maxLines: 5,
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
                outerLabelText: AppTexts.missionStatement,
                isRequired: false,
                minLines: 5,
                maxLines: 5,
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
              height: Platform.isIOS ? 32.h : 16.h,
            ),
          ],
        ),
      ),
    );
  }
}
