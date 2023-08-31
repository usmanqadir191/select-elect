import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../../../constants/constants.dart';
import '../../../../helpers/app_colors.dart';

class AddVolunteerExperienceForm extends StatelessWidget {
  const AddVolunteerExperienceForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
      return Form(
        key: politicianController.politicianOfficialKey,
        child: Container(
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
                      value: politicianController
                          .localVolunteerExperienceModel.value.startYear,
                      label: AppTexts.startYear,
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
                      validator: (value) {
                        return simpleValidator(value, null);
                      },
                      onSaved: (value) {
                        if (value != null) {
                          politicianController.localVolunteerExperienceModel
                              .value.startYear = value;
                          politicianController.update();
                        }
                        return null;
                      },
                      onChanged: (dynamic value) {
                        if (value != null) {
                          politicianController.localVolunteerExperienceModel
                              .value.startYear = value;
                          politicianController.localVolunteerExperienceModel
                              .value.endYear = null;
                          Get.find<AppConfigController>()
                              .getEndYearList(int.parse(value));
                          politicianController.update();
                        }
                        return null;
                      },
                    ),
                  ),
                  WidgetSpacer(
                    width: 8.w,
                  ),
                  Expanded(
                    child: CommonDropdownFormField(
                      value: politicianController
                          .localVolunteerExperienceModel.value.endYear,
                      label: AppTexts.endYear,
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
                      validator: (value) {
                        return simpleValidator(value, null);
                      },
                      onSaved: (value) {
                        if (value != null) {
                          politicianController.localVolunteerExperienceModel
                              .value.endYear = value;
                          politicianController.update();
                        }
                        return null;
                      },
                      onChanged: (dynamic value) {
                        if (value != null) {
                          politicianController.localVolunteerExperienceModel
                              .value.endYear = value;
                          politicianController.update();
                        }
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
                value: politicianController
                    .localVolunteerExperienceModel.value.state,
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
                onSaved: (value) {
                  if (value != null) {
                    politicianController
                        .localVolunteerExperienceModel.value.state = value;
                    politicianController.update();
                  }
                  return null;
                },
                onChanged: (dynamic value) {
                  if (value != null) {
                    politicianController
                        .localVolunteerExperienceModel.value.state = value;
                    politicianController.update();
                  }
                  return null;
                },
                validator: (value) {
                  return simpleValidator(value?.state, null);
                },
              ),
              WidgetSpacer(
                height: 16.h,
              ),

              ///volunteer title text field
              CommonTextFieldNewWithLabel(
                initialText: politicianController
                    .localVolunteerExperienceModel.value.volunteerTitle,
                outerLabelText: AppTexts.volunteerTitle,
                hintText: AppTexts.volunteerTitle,
                isRequired: true,
                filled: true,
                fillColor: AppColors.background,
                minLines: 1,
                maxLines: 1,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  politicianController.localVolunteerExperienceModel.value
                      .volunteerTitle = value;
                  politicianController.update();
                },
                validator: (value) {
                  return simpleValidator(value, null);
                },
                onChanged: (value) {
                  politicianController.localVolunteerExperienceModel.value
                      .volunteerTitle = value;
                  politicianController.update();
                },
              ),
              WidgetSpacer(
                height: 16.h,
              ),

              ///organization name text field
              CommonTextFieldNewWithLabel(
                initialText: politicianController
                    .localVolunteerExperienceModel.value.organization,
                outerLabelText: AppTexts.organizationName,
                hintText: AppTexts.organizationName,
                isRequired: false,
                filled: true,
                fillColor: AppColors.background,
                minLines: 1,
                maxLines: 1,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  politicianController
                      .localVolunteerExperienceModel.value.organization = value;
                  politicianController.update();
                },
                validator: (value) {
                  return null;
                },
                onChanged: (value) {
                  if (value != null) {
                    politicianController.localVolunteerExperienceModel.value
                        .organization = value;
                    politicianController.update();
                  }
                },
              ),
              WidgetSpacer(
                height: 16.h,
              ),

              ///role description text area
              CommonTextFieldNewWithLabel(
                outerLabelText: AppTexts.roleDescription,
                initialText: politicianController
                    .localVolunteerExperienceModel.value.roleDescription,
                hintText: AppTexts.writeHere,
                isRequired: false,
                filled: true,
                fillColor: AppColors.background,
                minLines: 6,
                maxLines: 15,
                contentPadding:
                    EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                onSaved: (value) {
                  politicianController.localVolunteerExperienceModel.value
                      .roleDescription = value;
                  politicianController.update();
                },
                validator: (value) {
                  return null;
                },
                onChanged: (value) {
                  politicianController.localVolunteerExperienceModel.value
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
                            if (politicianController.validateVolunteerForm()) {
                              politicianController.localVolunteerExperienceModel
                                      .value.userId =
                                  politicianController
                                      .currentPoliticianId.value;
                              politicianController.addVolunteerDetailRequest(
                                  politicianController
                                      .localVolunteerExperienceModel.value,
                                  isUpdate: politicianController
                                          .localVolunteerExperienceModel
                                          .value
                                          .isUpdate ??
                                      false);
                            }
                          },
                          isActive: true,
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 8.5.h),
                          title: (politicianController
                                      .localVolunteerExperienceModel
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
                      politicianController.localPoliticianModel.value
                          .isAddingVolunteerExp = false;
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
