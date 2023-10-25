import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class CreateJob extends StatelessWidget {
  const CreateJob({super.key});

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
              AppTexts.postJob,
              style: AppTextStyle.headingsH5,
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.jobTitle,
                isRequired: true,
                hintText: "Title",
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
            CommonDropdownFormField(
              dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
              label: AppTexts.category,
              isRequired: true,
              hintText: Text(
                AppTexts.egMarketing,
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
              label: AppTexts.jobType,
              hintText: Text(
                AppTexts.fullTime,
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              isRequired: true,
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
              label: AppTexts.salaryType,
              hintText: Text(
                AppTexts.perYear,
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              isRequired: true,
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
            Row(
              children: [
                Text(
                  AppTexts.salary,
                  style: AppTextStyle.bodySmallMedium,
                ),
                Text(
                  "*",
                  style: AppTextStyle.bodySmallMedium
                      .copyWith(color: AppColors.statesError500),
                ),
              ],
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            Row(
              children: [
                Expanded(
                  child: CommonTextFieldNewWithLabel(
                      outerLabelText: "",
                      isRequired: false,
                      hintText: AppTexts.min,
                      showLabel: false,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {},
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {},
                      filled: false),
                ),
                WidgetSpacer(
                  width: 8.w,
                ),
                Expanded(
                  child: CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.city,
                      isRequired: false,
                      hintText: AppTexts.max,
                      showLabel: false,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {},
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {},
                      filled: false),
                ),
              ],
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
              label: AppTexts.expiresAt,
              hintText: Text(
                AppTexts.egData,
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              isRequired: true,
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
              label: AppTexts.state,
              hintText: Text(
                AppTexts.egArizona,
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              isRequired: true,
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
              hintText: Text(
                AppTexts.egArizona,
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              isRequired: true,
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
            CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.jobDescription,
                isRequired: false,
                hintText: AppTexts.writeHere,
                maxLines: 4,
                minLines: 4,
                contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {},
                validator: (value) {
                  return null;
                },
                onChanged: (value) {},
                filled: false),
            WidgetSpacer(
              height: 24.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                title: AppTexts.post,
                isActive: true,
                textColor: AppColors.white,
                onTap: () {
                  Get.toNamed(routePostSuccess);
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
