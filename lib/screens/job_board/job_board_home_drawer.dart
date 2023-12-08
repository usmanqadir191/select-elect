import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class JobBoardHomeDrawer extends StatelessWidget {
  const JobBoardHomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: ListView(
          children: [
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 32.h,
                ),
                Text(
                  AppTexts.filter,
                  style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.state,
                    isRequired: true,
                    hintText: "e.g. Kansas",
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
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
                    outerLabelText: AppTexts.city,
                    isRequired: false,
                    hintText: "e.g. Lawrence",
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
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
                  label: AppTexts.orgType,
                  hintText: Text(
                    AppTexts.egArizona,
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
                  onChanged: (dynamic value) {
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.orgName,
                    isRequired: false,
                    hintText: "e.g. Lawrence",
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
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
                  hintText: Text(
                    AppTexts.egArizona,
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
                  onChanged: (dynamic value) {
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.jobType,
                  hintText: Text(
                    AppTexts.egArizona,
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
                  onChanged: (dynamic value) {
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  dropdownIcon: SvgPicture.asset(AppAssets.caretDown),
                  label: AppTexts.salaryType,
                  hintText: Text(
                    AppTexts.egArizona,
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
                  onChanged: (dynamic value) {
                    return null;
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
                  height: 24.h,
                ),
                SizedBox(
                  width: double.infinity,
                  child: MainButton(
                    title: AppTexts.apply,
                    isActive: false,
                    textColor: AppColors.generalOnDisabled,
                    onTap: () {
                      //Get.toNamed(routeHomeBallotResult);
                    },
                  ),
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
              ],
            ),
          ],
        ));
  }
}
