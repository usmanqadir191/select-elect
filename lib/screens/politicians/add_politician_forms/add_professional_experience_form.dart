import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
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
                          .localProfessionalExperience.value.startYear,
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
                        politicianController.localProfessionalExperience.value
                            .startYear = value;
                        politicianController
                            .localProfessionalExperience.value.endYear = null;
                        Get.find<AppConfigController>()
                            .getEndYearList(int.parse(value));
                        politicianController.update();
                        return null;
                      },
                      onSaved: (dynamic value) {
                        politicianController.localProfessionalExperience.value
                            .startYear = value;
                        politicianController.update();
                        return null;
                      },
                    ),
                  ),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  Expanded(
                    child: CommonDropdownFormField(
                      label: AppTexts.endYear,
                      value: politicianController
                          .localProfessionalExperience.value.endYear,
                      isRequired: true,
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
                        politicianController
                            .localProfessionalExperience.value.endYear = value;
                        politicianController.update();
                        return null;
                      },
                      onSaved: (dynamic value) {
                        politicianController
                            .localProfessionalExperience.value.endYear = value;
                        politicianController.update();
                        return null;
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
                value: politicianController
                    .localProfessionalExperience.value.state,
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
                  politicianController.localProfessionalExperience.value.state =
                      value;
                  politicianController.update();
                  return;
                },
                onSaved: (dynamic value) {
                  politicianController.localProfessionalExperience.value.state =
                      value;
                  politicianController.update();
                  return;
                },
              ),
              WidgetSpacer(
                height: 16.h,
              ),

              ///job title dropdown
              CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.jobTitle,
                hintText: AppTexts.jobTitle,
                initialText: politicianController
                    .localProfessionalExperience.value.jobTitle,
                isRequired: true,
                filled: true,
                fillColor: AppColors.background,
                minLines: 1,
                maxLines: 1,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  politicianController
                      .localProfessionalExperience.value.jobTitle = value;
                  politicianController.update();
                },
                validator: (value) {
                  return simpleValidator(value, null);
                },
                onChanged: (value) {
                  politicianController
                      .localProfessionalExperience.value.jobTitle = value;
                  politicianController.update();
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
                initialText: politicianController
                    .localProfessionalExperience.value.company,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  politicianController
                      .localProfessionalExperience.value.company = value;
                  politicianController.update();
                },
                validator: (value) {
                  return simpleValidator(value, null);
                },
                onChanged: (value) {
                  politicianController
                      .localProfessionalExperience.value.company = value;
                  politicianController.update();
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
                initialText: politicianController
                    .localProfessionalExperience.value.roleDescription,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  politicianController.localProfessionalExperience.value
                      .roleDescription = value;
                  politicianController.update();
                },
                validator: (value) {
                  return null;
                },
                onChanged: (value) {
                  politicianController.localProfessionalExperience.value
                      .roleDescription = value;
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
                            if (politicianController
                                .validateProfessionalExperienceForm()) {
                              politicianController.localProfessionalExperience
                                      .value.userId =
                                  politicianController
                                      .currentPoliticianId.value;
                              politicianController
                                  .addProfessionalExperienceRequest(
                                      politicianController
                                          .localProfessionalExperience.value,
                                      isUpdate: politicianController
                                              .localProfessionalExperience
                                              .value
                                              .isUpdate ??
                                          false);
                            } else {}
                          },
                          isActive: politicianController
                              .checkProfessionalExperienceFormButtonState(),
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 8.5.h),
                          title: (politicianController
                                      .localProfessionalExperience
                                      .value
                                      .isUpdate ??
                                  false)
                              ? AppTexts.update
                              : AppTexts.addExperience)),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  CommonIconButton(
                    onTap: () {
                      politicianController.localProfessionalExperience.value =
                          ProfessionalExperienceModel();
                      politicianController.localPoliticianModel.value
                          .isAddingProfessionalExp = false;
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
