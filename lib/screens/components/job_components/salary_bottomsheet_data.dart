import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/jobboard_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class SalaryBottomSheetData extends StatelessWidget {
  SalaryBottomSheetData({
    super.key,
  });

  final GlobalKey<FormState> formKey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<JobBoardController>(builder: (jobController) {
      return Form(
        key: formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            GestureDetector(
              onTap: () {
                Get.back();
              },
              child: Container(
                margin: EdgeInsets.symmetric(vertical: 8.h),
                child: Row(
                  children: [
                    SvgPicture.asset(AppAssets.cross),
                    WidgetSpacer(
                      width: 20.w,
                    ),
                    Text(
                      AppTexts.salary,
                      style: AppTextStyle.headingH6,
                    )
                  ],
                ),
              ),
            ),
            WidgetSpacer(
              height: 12.h,
            ),
            CommonDropdownFormField(
              dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
              label: AppTexts.salaryType,
              hintText: Text(
                AppTexts.select,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
              ),
              items:
                  Get.find<AppConfigController>().jobSalaryType.keys.map((key) {
                return DropdownMenuItem<String>(
                  value: Get.find<AppConfigController>()
                      .jobSalaryType[key]
                      .toString(),
                  child: Text(
                    key
                            .replaceAll('_', ' ')
                            .toString()
                            .toLowerCase()
                            .capitalize ??
                        "",
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyle.bodyNormalRegular,
                  ),
                );
              }).toList(),
              onChanged: (dynamic value) {
                jobController.jobSearchModel.value.salaryType = value;
                jobController.update();
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Text(
              AppTexts.salary,
              style: AppTextStyle.bodySmallMedium,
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
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        jobController.jobSearchModel.value.minSalary =
                            value ?? null;
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        jobController.jobSearchModel.value.minSalary =
                            value ?? null;
                        jobController.update();
                      },
                      filled: false),
                ),
                WidgetSpacer(
                  width: 8.w,
                ),
                Expanded(
                  child: CommonTextFieldNewWithLabel(
                      outerLabelText: "",
                      isRequired: false,
                      hintText: AppTexts.max,
                      showLabel: false,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        jobController.jobSearchModel.value.maxSalary =
                            value ?? null;
                        jobController.update();
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        jobController.jobSearchModel.value.maxSalary =
                            value ?? null;
                        jobController.update();
                      },
                      filled: false),
                ),
              ],
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                title: AppTexts.apply,
                isActive: jobController.jobSearchModel.value.salaryType !=
                            null ||
                        jobController.jobSearchModel.value.maxSalary != null ||
                        jobController.jobSearchModel.value.minSalary != null
                    ? true
                    : false,
                textColor: jobController.jobSearchModel.value.salaryType !=
                            null ||
                        jobController.jobSearchModel.value.maxSalary != null ||
                        jobController.jobSearchModel.value.minSalary != null
                    ? AppColors.white
                    : AppColors.generalOnDisabled,
                onTap: () {
                  if (formKey.currentState!.validate()) {
                    formKey.currentState!.save();
                    jobController.searchFromJobs();
                    Get.back();
                  }
                },
              ),
            ),
          ],
        ),
      );
    });
  }
}
