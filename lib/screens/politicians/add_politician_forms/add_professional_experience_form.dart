import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_switch.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';
import '../../../../constants/constants.dart';
import '../../../../helpers/app_colors.dart';

class AddProfessionalExperienceForm extends StatelessWidget {
  const AddProfessionalExperienceForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
      return Container(
        padding: EdgeInsets.all(16.h),
        decoration: BoxDecoration(
          color: AppColors.primary100,
          borderRadius: BorderRadius.circular(kBorderRadius8),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            ///election year dropdown
            Row(
              children: [
                Expanded(
                  child: CommonDropdownFormField(
                    label: AppTexts.startYear,
                    isRequired: true,
                    hintText: Text(
                      AppTexts.startYear,
                      style: AppTextStyle.bodyNormalRegular.copyWith(
                          fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    items: years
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
                      ///TODO
                    },
                  ),
                ),
                WidgetSpacer(
                  width: 8.w,
                ),
                Expanded(
                  child: CommonDropdownFormField(
                    label: AppTexts.endYear,
                    isRequired: true,
                    hintText: Text(
                      AppTexts.endYear,
                      style: AppTextStyle.bodyNormalRegular.copyWith(
                          fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                    ),
                    items: years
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
                      ///TODO
                    },
                  ),
                ),
              ],
            ),
            WidgetSpacer(
              height: 16.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Text(
                  AppTexts.wasElected,
                  style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                ),
                CustomSwitch(value: false, onChanged: (v) {})
              ],
            ),
            WidgetSpacer(
              height: 16.h,
            ),

            ///state dropdown
            CommonDropdownFormField(
              label: AppTexts.state,
              isRequired: true,
              hintText: Text(
                AppTexts.state,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 14.sp, color: AppColors.generalPlaceHolder),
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
                ///TODO
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),

            ///job title dropdown
            CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.jobTitle,
              hintText: AppTexts.jobTitle,
              isRequired: true,
              filled: true,
              fillColor: AppColors.background,
              minLines: 1,
              maxLines: 1,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              onSaved: (value) {
                ///TODO of job title on saved
              },
              validator: (value) {
                ///TODO job title validator
                return null;
              },
              onChanged: (value) {
                ///TODO of job title on changed
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),

            ///company name text field
            CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.company,
              hintText: AppTexts.company,
              isRequired: true,
              filled: true,
              fillColor: AppColors.background,
              minLines: 1,
              maxLines: 1,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              onSaved: (value) {
                ///TODO of company name on saved
              },
              validator: (value) {
                ///TODO company name validator
                return null;
              },
              onChanged: (value) {
                ///TODO of company name on changed
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),

            ///role description text area
            CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.roleDescription,
              hintText: AppTexts.writeHere,
              isRequired: false,
              filled: true,
              fillColor: AppColors.background,
              minLines: 6,
              maxLines: 15,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              onSaved: (value) {
                ///TODO of role description on saved
              },
              validator: (value) {
                ///TODO of role description validator
                return null;
              },
              onChanged: (value) {
                ///TODO of role description on changed
              },
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            Row(
              children: [
                Expanded(
                    child: MainButton(
                        onTap: () {
                          politicianController.addPolitician.value
                              .professionalExperiences ??= [];
                          politicianController
                              .addPolitician.value.professionalExperiences!
                              .add(ProfessionalExperienceModel());
                          politicianController.addPolitician.value
                              .isAddingProfessionalExp = false;
                          politicianController.update();
                        },
                        isActive: true,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 8.5.h),
                        title: AppTexts.addExperience)),
                WidgetSpacer(
                  width: 8.w,
                ),
                CommonIconButton(
                  onTap: () {
                    politicianController
                        .addPolitician.value.isAddingProfessionalExp = false;
                    politicianController.update();
                  },
                  iconColor: AppColors.generalPrimary,
                  fillColor: AppColors.background,
                  svg: AppAssets.delete,
                  height: 20.h,
                  width: 16.67.w,
                )
              ],
            )
          ],
        ),
      );
    });
  }
}
