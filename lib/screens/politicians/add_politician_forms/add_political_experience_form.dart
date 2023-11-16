import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_switch.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/auto_complete%20textfield.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../../../constants/constants.dart';
import '../../../../helpers/app_colors.dart';

class AddPoliticalExperienceForm extends StatelessWidget {
  const AddPoliticalExperienceForm({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
      return Padding(
        padding: EdgeInsets.only(bottom: 50.h),
        child: Container(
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
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      AppTexts.wasElected,
                      style: AppTextStyle.bodySmallMedium
                          .copyWith(fontSize: 14.sp),
                    ),
                    Container(
                      decoration: BoxDecoration(
                          color: politicianController
                                  .localPoliticalExperience.value.wasElected!
                              ? AppColors.primary
                              : AppColors.white,
                          border: Border.all(color: AppColors.generalTertiary),
                          borderRadius: BorderRadius.circular(100.r)),
                      child: CustomSwitch(
                        value: politicianController
                            .localPoliticalExperience.value.wasElected!,
                        onChanged: (v) {
                          politicianController
                              .localPoliticalExperience.value.wasElected = v;
                          politicianController.update();
                        },
                      ),
                    )
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: CommonDropdownFormField(
                        value: politicianController
                            .localPoliticalExperience.value.startYear,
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
                        onSearch: (item, searchValue) {
                          log("searchValue");
                          log(searchValue);
                          return item.value.toString().contains(searchValue);
                        },
                        onChanged: (dynamic value) {
                          politicianController
                              .localPoliticalExperience.value.startYear = value;
                          politicianController
                              .localPoliticalExperience.value.endYear = null;
                          Get.find<AppConfigController>()
                              .getEndYearList(int.parse(value ?? ""));
                          politicianController.update();
                          return null;
                        },
                        onSaved: (value) {
                          politicianController
                              .localPoliticalExperience.value.startYear = value;
                          politicianController.update();
                          return null;
                        },
                      ),
                    ),
                    WidgetSpacer(
                      width: 16.w,
                    ),
                    Expanded(
                      child: CommonDropdownFormField(
                        value: politicianController
                            .localPoliticalExperience.value.endYear,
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
                        onChanged: (dynamic value) {
                          politicianController
                              .localPoliticalExperience.value.endYear = value;
                          politicianController.update();
                          return null;
                        },
                        onSaved: (value) {
                          politicianController
                              .localPoliticalExperience.value.endYear = value;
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

                ///type of elections dropdown
                CommonDropdownFormField(
                  label: AppTexts.typeOfElections,
                  value: politicianController
                      .localPoliticalExperience.value.typeOfElection,
                  isRequired: true,
                  hintText: Text(
                    AppTexts.typeOfElections,
                    style: AppTextStyle.bodyNormalRegular.copyWith(
                        fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: Get.find<AppConfigController>()
                      .electionTypes
                      .map((GlobalPartyLevelModel item) =>
                          DropdownMenuItem<GlobalPartyLevelModel>(
                            value: item,
                            child: Text(
                              item.name ?? '',
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  validator: (value) {
                    return simpleValidator(value?.name, null);
                  },
                  onChanged: (dynamic value) {
                    politicianController
                        .localPoliticalExperience.value.typeOfElection = value;
                    politicianController.update();
                    return null;
                  },
                  onSaved: (value) {
                    politicianController
                        .localPoliticalExperience.value.typeOfElection = value;
                    politicianController.update();
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),

                ///state dropdown
                CommonDropdownFormField(
                  label: AppTexts.state,
                  value:
                      politicianController.localPoliticalExperience.value.state,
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
                  validator: (value) {
                    return simpleValidator(value?.state, null);
                  },
                  onChanged: (dynamic value) {
                    politicianController.localPoliticalExperience.value.state =
                        value;
                    politicianController.update();
                    return null;
                  },
                  onSaved: (value) {
                    politicianController.localPoliticalExperience.value.state =
                        value;
                    politicianController.update();
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),

                ///position name text field
                TextFieldWithSuggestion(
                  controller: politicianController.positionController,
                  outerLabelText: AppTexts.position,
                  isRequired: true,
                  showLabel: true,
                  // selectedValue: politicianController
                  //     .localPoliticalExperience.value.positionName,
                  suggestions: Get.find<AppConfigController>().positions,
                  onSaved: (String? newValue) {
                    politicianController
                        .localPoliticalExperience.value.positionName = newValue;
                    politicianController.update();
                  },
                  onChanged: (String? newValue) {
                    politicianController
                        .localPoliticalExperience.value.positionName = newValue;
                    politicianController.update();
                  },
                  onItemSubmitted: (value) {
                    politicianController
                        .localPoliticalExperience.value.positionName = value.id;
                    politicianController.positionController.text =
                        value.name ?? "";
                    print(value.id);
                    politicianController.update();
                    return true;
                  },
                  validator: (value) {
                    return null;
                  },
                  itemBuilder: (context, item) {
                    return ListTile(
                      title: Text(item.name!),
                    );
                  },
                  itemFilter: (item, query) {
                    return item.name!
                        .toLowerCase()
                        .contains(query.toLowerCase());
                  },
                  itemSorter: (a, b) {
                    return a.name!.compareTo(b.name!);
                  },
                ),
                // CommonTextFieldNewWithLabel(
                //   initialText: politicianController
                //       .localPoliticalExperience.value.position,
                //   outerLabelText: AppTexts.position,
                //   hintText: AppTexts.position,
                //   isRequired: true,
                //   filled: true,
                //   fillColor: AppColors.background,
                //   minLines: 1,
                //   maxLines: 1,
                //   contentPadding:
                //       EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                //   onSaved: (value) {
                //     politicianController.localPoliticalExperience.value.position =
                //         value;
                //     politicianController.update();
                //   },
                //   validator: (value) {
                //     return simpleValidator(value, null);
                //   },
                //   onChanged: (value) {
                //     politicianController.localPoliticalExperience.value.position =
                //         value;
                //     politicianController.update();
                //   },
                // ),
                WidgetSpacer(
                  height: 16.h,
                ),

                ///party affiliation dropdown
                CommonDropdownFormField(
                  value: politicianController
                      .localPoliticalExperience.value.partyAffiliation,
                  label: AppTexts.partyAffiliation,
                  dropdownMaxHeight: 150.h,
                  isRequired: false,
                  hintText: Text(
                    AppTexts.partyAffiliation,
                    style: AppTextStyle.bodyNormalRegular.copyWith(
                        fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: Get.find<AppConfigController>()
                      .partyAffiliations
                      .map((GlobalPartyLevelModel item) =>
                          DropdownMenuItem<GlobalPartyLevelModel>(
                            value: item,
                            child: Text(
                              item.name ?? "",
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  validator: (value) {
                    return null;
                  },
                  onChanged: (dynamic value) {
                    politicianController.localPoliticalExperience.value
                        .partyAffiliation = value;
                    politicianController.update();
                    return null;
                  },
                  onSaved: (value) {
                    politicianController.localPoliticalExperience.value
                        .partyAffiliation = value;
                    politicianController.update();
                    return null;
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
                                  .validatePoliticalExperienceForm()) {
                                politicianController
                                        .localPoliticalExperience.value.userId =
                                    politicianController
                                        .currentPoliticianId.value;
                                politicianController
                                    .addPoliticalExperienceRequest(
                                        politicianController
                                            .localPoliticalExperience.value,
                                        isUpdate: politicianController
                                                .localPoliticalExperience
                                                .value
                                                .isUpdate ??
                                            false);
                              }
                            },
                            isActive: politicianController
                                .checkAddPoliticalExperienceFormButtonState(),
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 8.5.h),
                            title: (politicianController
                                        .localPoliticalExperience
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
                            .isAddingPoliticalExperience = false;
                        politicianController.localPoliticalExperience.value =
                            PoliticalExperienceModel();
                        politicianController.update();
                      },
                      iconColor: AppColors.generalPrimary,
                      fillColor: AppColors.background,
                      svg: AppAssets.delete,
                      padding: EdgeInsets.symmetric(
                          horizontal: 11.w, vertical: 11.h),
                    )
                  ],
                )
              ],
            ),
          ),
        ),
      );
    });
  }
}
