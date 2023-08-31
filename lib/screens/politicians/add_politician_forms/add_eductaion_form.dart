import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_state_model.dart';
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
        child: Form(
          key: politicianController.politicianOfficialKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              ///election year dropdown
              Row(
                children: [
                  Expanded(
                    child: CommonDropdownFormField(
                      label: AppTexts.startYear,
                      value: politicianController
                          .localEducationModel.value.startYear,
                      isRequired: true,
                      hintText: Text(
                        AppTexts.startYear,
                        style: AppTextStyle.bodyNormalRegular.copyWith(
                            fontSize: 14.sp,
                            color: AppColors.generalPlaceHolder),
                      ),
                      items: Get.find<AppConfigController>()
                          .getStartYearsTillCurrentYear()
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
                        politicianController
                            .localEducationModel.value.startYear = value;
                        politicianController.localEducationModel.value.endYear =
                            null;
                        Get.find<AppConfigController>()
                            .getEndYearList(int.parse(value));
                        politicianController.update();
                        return null;
                      },
                      onSaved: (dynamic value) {
                        politicianController
                            .localEducationModel.value.startYear = value;
                        politicianController.update();
                        return null;
                      },
                      validator: (value) {
                        return simpleValidator(value, null);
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
                      value: politicianController
                          .localEducationModel.value.endYear,
                      hintText: Text(
                        AppTexts.endYear,
                        style: AppTextStyle.bodyNormalRegular.copyWith(
                            fontSize: 14.sp,
                            color: AppColors.generalPlaceHolder),
                      ),
                      items: Get.find<AppConfigController>()
                          .endYears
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
                        politicianController.localEducationModel.value.endYear =
                            value;
                        politicianController.update();
                        return null;
                      },
                      onSaved: (dynamic value) {
                        politicianController.localEducationModel.value.endYear =
                            value;
                        politicianController.update();
                        return null;
                      },
                      validator: (value) {
                        return simpleValidator(value, null);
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
                value: politicianController.localEducationModel.value.state,
                label: AppTexts.state,
                isRequired: true,
                hintText: Text(
                  AppTexts.state,
                  style: AppTextStyle.bodyNormalRegular.copyWith(
                      fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                ),
                items: Get.find<AppConfigController>()
                    .states
                    .map((GlobalStateModel item) =>
                        DropdownMenuItem<GlobalStateModel>(
                          value: item,
                          child: Text(
                            item.state ?? "",
                            style: AppTextStyle.bodyNormalRegular,
                            // overflow: TextOverflow.ellipsis,
                          ),
                        ))
                    .toList(),
                onChanged: (dynamic value) {
                  politicianController.localEducationModel.value.state = value;
                  politicianController.update();
                  return null;
                },
                onSaved: (dynamic value) {
                  politicianController.localEducationModel.value.state = value;
                  politicianController.update();
                  return null;
                },
                validator: (value) {
                  return simpleValidator(value.state, null);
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
                initialText:
                    politicianController.localEducationModel.value.degreeTitle,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  politicianController.localEducationModel.value.degreeTitle =
                      value;
                  politicianController.update();
                },
                validator: (value) {
                  return simpleValidator(value, null);
                },
                onChanged: (value) {
                  politicianController.localEducationModel.value.degreeTitle =
                      value;
                  politicianController.update();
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
                initialText: politicianController
                    .localEducationModel.value.schoolOrInstitute,
                fillColor: AppColors.background,
                minLines: 1,
                maxLines: 1,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  politicianController
                      .localEducationModel.value.schoolOrInstitute = value;
                },
                validator: (value) {
                  return simpleValidator(value, null);
                },
                onChanged: (value) {
                  politicianController
                      .localEducationModel.value.schoolOrInstitute = value;
                  politicianController.update();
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
                            if (politicianController.validateEducationForm()) {
                              politicianController
                                      .localEducationModel.value.userId =
                                  politicianController
                                      .currentPoliticianId.value;
                              politicianController.addEducationRequest(
                                  politicianController
                                      .localEducationModel.value,
                                  isUpdate: politicianController
                                          .localEducationModel.value.isUpdate ??
                                      false);
                            }
                          },
                          isActive: politicianController
                              .checkAddEducationFormButtonState(),
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 8.5.h),
                          title: (politicianController
                                      .localEducationModel.value.isUpdate ??
                                  false)
                              ? AppTexts.update
                              : AppTexts.addEducation)),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  CommonIconButton(
                    onTap: () {
                      politicianController.localEducationModel.value =
                          EducationModel();
                      politicianController
                          .localPoliticianModel.value.isAddingEducation = false;
                      politicianController.update();
                    },
                    iconColor: AppColors.generalPrimary,
                    fillColor: AppColors.background,
                    svg: AppAssets.delete,
                    padding: EdgeInsets.symmetric(
                        horizontal: 11.5.w, vertical: 11.5.h),
                  )
                ],
              )
            ],
          ),
        ),
      );
    });
  }
}
