import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:select_elect/helpers/app_colors.dart";
import "package:select_elect/helpers/app_text.dart";
import "package:select_elect/helpers/app_text_style.dart";
import "package:select_elect/screens/components/appbar/common_appbar.dart";
import "package:select_elect/screens/components/drop_down/common_dropdown.dart";
import "package:select_elect/screens/components/spacers/spacer.dart";
import "package:select_elect/screens/components/text_field/common_textfield_with_label.dart";
import "package:select_elect/utils/extra_function.dart";

class IssueDetailsScreen extends StatelessWidget {
  final bool? showAppBar;
  const IssueDetailsScreen({super.key, this.showAppBar});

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
                  AppTexts.issueDetails,
                  style: AppTextStyle.headingsH5,
                ),
              ],
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.issueTitle,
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
            CommonDropdownFormField(
              label: AppTexts.politicalLevel,
              isRequired: true,
              items: politicalLevel
                  .map((String item) => DropdownMenuItem<String>(
                        value: item,
                        child: Text(
                          item,
                          style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
                          // overflow: TextOverflow.ellipsis,
                        ),
                      ))
                  .toList(),
              value: "Federal",
              onChanged: (dynamic value) {},
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.description,
                isRequired: true,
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
          ],
        ),
      ),
    );
  }
}
