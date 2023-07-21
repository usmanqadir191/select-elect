import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class PoliticianName extends StatelessWidget {
  final bool? showAppBar;

  const PoliticianName({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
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
                    AppTexts.politicianName,
                    style: AppTextStyle.headingsH5
                        .copyWith(fontSize: 24.sp, height: 1.6),
                  ),
                ],
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.prefix,
                  isRequired: false,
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
                  outerLabelText: AppTexts.firstName,
                  isRequired: true,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO of politician first name on saved
                  },
                  validator: (value) {
                    ///TODO of politician first name validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO of politician first name on changed
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.middleName,
                  capitalization: TextCapitalization.none,
                  isRequired: false,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO of politician middle name on saved
                  },
                  onChanged: (value) {
                    ///TODO of politician middle name on changed
                  },
                  validator: (value) {
                    ///TODO of politician middle name validator
                    return null;
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.lastName,
                  isRequired: true,
                  capitalization: TextCapitalization.none,
                  contentPadding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  onSaved: (value) {
                    ///TODO fo politician lst name on saved
                  },
                  validator: (value) {
                    ///TODO fo politician last name validator
                    return null;
                  },
                  onChanged: (value) {
                    ///TODO fo politician last name on changed
                  },
                  filled: false),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.suffix,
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
                  filled: false),
              WidgetSpacer(
                height: 40.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
