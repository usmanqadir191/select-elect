import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';
import '../../../../constants/constants.dart';
import '../../../../helpers/app_colors.dart';

class AddEducationForm extends StatelessWidget {
  const AddEducationForm({Key? key}) : super(key: key);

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

            ///state dropdown
            CommonDropdownFormField(
              label: AppTexts.state,
              isRequired: true,
              hintText: Text(
                AppTexts.state,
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
            WidgetSpacer(
              height: 16.h,
            ),

            ///volunteer title text field
            CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.degreeTitle,
              hintText: AppTexts.degreeTitle,
              isRequired: true,
              filled: true,
              fillColor: AppColors.background,
              minLines: 1,
              maxLines: 1,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              onSaved: (value) {
                ///TODO of degree title on saved
              },
              validator: (value) {
                ///TODO of degree title validator
                return null;
              },
              onChanged: (value) {
                ///TODO of degree title on changed
              },
            ),
            WidgetSpacer(
              height: 16.h,
            ),

            ///school name text field
            CommonTextFieldNewWithLabel(
              outerLabelText: AppTexts.school,
              hintText: AppTexts.school,
              isRequired: true,
              filled: true,
              fillColor: AppColors.background,
              minLines: 1,
              maxLines: 1,
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
              onSaved: (value) {
                ///TODO of school name on saved
              },
              validator: (value) {
                ///TODO of school name validator
                return null;
              },
              onChanged: (value) {
                ///TODO of school on changed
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
                          politicianController
                              .addPolitician.value.educations ??= [];
                          politicianController.addPolitician.value.educations!
                              .add(EducationModel());
                          politicianController
                              .addPolitician.value.isAddingEducation = false;
                          politicianController.update();
                        },
                        isActive: true,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 8.5.h),
                        title: AppTexts.addEducation)),
                WidgetSpacer(
                  width: 8.w,
                ),
                CommonIconButton(
                  onTap: () {
                    politicianController.addPolitician.value.isAddingEducation =
                        false;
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
