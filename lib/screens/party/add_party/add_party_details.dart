import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_county_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddPartyDetailScreen extends StatelessWidget {
  final bool? showAppBar;

  const AddPartyDetailScreen({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
              )
            : null,
        body: Form(
          key: partyController.partyDetailsFormKey,
          child: SingleChildScrollView(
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
                      AppTexts.partyDetails,
                      style: AppTextStyle.headingsH5,
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.partyName,
                    isRequired: true,
                    initialText: partyController
                        .localAddParty.value.partyDetails.partyName,
                    inputType: TextInputType.name,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.name);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.name);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),

                ///party level dropdown
                CommonDropdownFormField(
                  label: AppTexts.partyLevel,
                  value: Get.find<AppConfigController>().levels.first,
                  isRequired: true,
                  hintText: Text(
                    AppTexts.partyLevel,
                    style: AppTextStyle.bodyNormalRegular.copyWith(
                        fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: Get.find<AppConfigController>()
                      .levels
                      .map((GlobalPartyLevelModel item) =>
                          DropdownMenuItem<GlobalPartyLevelModel>(
                            value: item,
                            child: Text(
                              item.name!,
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  validator: (value) {
                    return simpleValidator(value?.name, null);
                  },
                  onSaved: (value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.partyLevel);
                    return null;
                  },
                  onChanged: (dynamic value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.partyLevel);
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),

                ///party affiliation dropdown
                CommonDropdownFormField(
                    label: AppTexts.addPartyAffiliation,
                    value: partyController
                        .localAddParty.value.partyDetails.partyAffiliation,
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
                    onChanged: (dynamic value) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.affiliation);
                      return null;
                    },
                    onSaved: (dynamic value) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.affiliation);
                      return null;
                    }),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  label: AppTexts.ideology,
                  value: Get.find<AppConfigController>()
                      .organizationIdeology
                      .first,
                  isRequired: true,
                  hintText: Text(
                    AppTexts.ideology,
                    style: AppTextStyle.bodyNormalRegular.copyWith(
                        fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: Get.find<AppConfigController>()
                      .organizationIdeology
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
                  onChanged: (dynamic value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.ideology);
                    return null;
                  },
                  onSaved: (value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.ideology);
                    return null;
                  },
                  validator: (value) {
                    return simpleValidator(value?.name, null);
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),

                ///state name dropdown
                CommonDropdownFormField(
                  value: Get.find<AppConfigController>().states.first,
                  label: AppTexts.stateName,
                  isRequired: true,
                  hintText: Text(
                    AppTexts.stateName,
                    style: AppTextStyle.bodyNormalRegular.copyWith(
                        fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: Get.find<AppConfigController>()
                      .states
                      .map((GlobalStateModel item) =>
                          DropdownMenuItem<GlobalStateModel>(
                            value: item,
                            child: Text(
                              item.state!,
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  validator: (value) {
                    return simpleValidator(value?.state, null);
                  },
                  onSaved: (value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.stateName);
                    return null;
                  },
                  onChanged: (dynamic value) {
                    if (value != null) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.stateName);
                    }
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),

                ///county name dropdown
                CommonDropdownFormField(
                  value: partyController.localAddParty.value.partyDetails.state
                      ?.stateCounties?.first,
                  label: AppTexts.countyName,
                  isRequired: true,
                  hintText: Text(
                    AppTexts.countyName,
                    style: AppTextStyle.bodyNormalRegular.copyWith(
                        fontSize: 14.sp, color: AppColors.generalPlaceHolder),
                  ),
                  items: (partyController.localAddParty.value.partyDetails.state
                              ?.stateCounties ??
                          [])
                      .map((GlobalCountyModel item) =>
                          DropdownMenuItem<GlobalCountyModel>(
                            value: item,
                            child: Text(
                              item.countyName ?? "",
                              style: AppTextStyle.bodyNormalRegular,
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  validator: (value) {
                    return simpleValidator(value?.countyName, null);
                  },
                  onSaved: (value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.county);
                    return null;
                  },
                  onChanged: (partyController.localAddParty.value.partyDetails
                              .state?.stateCounties?.isNotEmpty ??
                          false)
                      ? (dynamic value) {
                          if (value != null) {
                            partyController.addUpPartyDetailsToLocal(
                                value, PartyDetailEnums.county);
                          }
                          return null;
                        }
                      : null,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.about,
                    isRequired: false,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    minLines: 5,
                    maxLines: 5,
                    initialText:
                        partyController.localAddParty.value.partyDetails.about,
                    onSaved: (value) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.about);
                    },
                    validator: (value) {
                      ///TODO of politician prefix validator
                      return null;
                    },
                    onChanged: (value) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.about);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                // CommonTextFieldNewWithLabel(
                //     outerLabelText: AppTexts.partyPosition,
                //     isRequired: false,
                //     minLines: 4,
                //     maxLines: 4,
                //     initialText: partyController
                //         .localAddParty.value.partyDetails?.partyPosition,
                //     contentPadding:
                //         EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                //     onSaved: (value) {
                //       partyController.addUpPartyDetailsToLocal(
                //           value, PartyDetailEnums.partyPosition);
                //     },
                //     validator: (value) {
                //       ///TODO of politician prefix validator
                //       return null;
                //     },
                //     onChanged: (value) {
                //       partyController.addUpPartyDetailsToLocal(
                //           value, PartyDetailEnums.partyPosition);
                //     },
                //     filled: false),
                // WidgetSpacer(
                //   height: 16.h,
                // ),
                // const PartyIdeologyComponent(
                //   selected: "Right",
                // ),
                // CommonTextFieldNewWithLabel(
                //     outerLabelText: AppTexts.ideology,
                //     isRequired: false,
                //     minLines: 5,
                //     maxLines: 5,
                //     initialText: partyController
                //         .localAddParty.value.partyDetails?.ideology,
                //     contentPadding:
                //         EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                //     onSaved: (value) {
                //       partyController.addUpPartyDetailsToLocal(
                //           value, PartyDetailEnums.ideology);
                //     },
                //     validator: (value) {
                //       ///TODO of politician prefix validator
                //       return null;
                //     },
                //     onChanged: (value) {
                //       partyController.addUpPartyDetailsToLocal(
                //           value, PartyDetailEnums.ideology);
                //     },
                //     filled: false),
                // WidgetSpacer(
                //   height: 16.h,
                // ),
                // CommonTextFieldNewWithLabel(
                //     outerLabelText: AppTexts.spectrum,
                //     isRequired: false,
                //     minLines: 5,
                //     maxLines: 5,
                //     initialText: partyController
                //         .localAddParty.value.partyDetails?.spectrum,
                //     contentPadding:
                //         EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                //     onSaved: (value) {
                //       partyController.addUpPartyDetailsToLocal(
                //           value, PartyDetailEnums.spectrum);
                //     },
                //     validator: (value) {
                //       ///TODO of politician prefix validator
                //       return null;
                //     },
                //     onChanged: (value) {
                //       partyController.addUpPartyDetailsToLocal(
                //           value, PartyDetailEnums.spectrum);
                //     },
                //     filled: false),
                // WidgetSpacer(
                //   height: 16.h,
                // ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.missionStatement,
                    isRequired: false,
                    minLines: 5,
                    maxLines: 5,
                    initialText: partyController
                        .localAddParty.value.partyDetails.missionStatement,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.missionStatement);
                    },
                    validator: (value) {
                      ///TODO of politician prefix validator
                      return null;
                    },
                    onChanged: (value) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.missionStatement);
                    },
                    filled: false),
                WidgetSpacer(
                  height: Platform.isIOS ? 32.h : 16.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
