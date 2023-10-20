import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/drop_down/common_dropdown.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class OrganizationDetailPage extends StatelessWidget {
  final bool? showAppBar;

  const OrganizationDetailPage({super.key, this.showAppBar = false});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
                title: partyController.partyDetail?.name,
                centerTitle: false)
            : null,
        body: Form(
          key: partyController.partyDetailsFormKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      AppTexts.organizationDetails,
                      style: AppTextStyle.headingsH5,
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    initialText: partyController
                        .localAddParty.value.partyDetails.partyName,
                    outerLabelText: AppTexts.organizationName,
                    isRequired: true,
                    hintText: AppTexts.name,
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
                CommonDropdownFormField(
                  label: AppTexts.geographicLevel,
                  isRequired: true,
                  items: Get.find<AppConfigController>()
                      .levels
                      .map((GlobalPartyLevelModel item) =>
                          DropdownMenuItem<GlobalPartyLevelModel>(
                            value: item,
                            child: Text(
                              item.name ?? "",
                              style: AppTextStyle.bodyNormalRegular
                                  .copyWith(fontSize: 16.sp),
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  value: partyController
                      .localAddParty.value.partyDetails.partyLevel,
                  onChanged: (dynamic value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.partyLevel);
                    return null;
                  },
                  onSaved: (dynamic value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.partyLevel);
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.partisanship,
                  style: AppTextStyle.bodySmallMedium,
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                ListView.builder(
                  itemCount: partisanship.length,
                  shrinkWrap: true,
                  padding: EdgeInsets.zero,
                  physics: const NeverScrollableScrollPhysics(),
                  itemBuilder: (context, index) {
                    return Column(
                      children: [
                        Container(
                          margin: EdgeInsets.only(top: 8.h),
                          child: CommonRadioTile(
                            isImageRequired: false,
                            selectedValue: partyController.localAddParty.value
                                    .partyDetails.partisanship ??
                                "",
                            radioButtonValue: partisanship[index],
                            onPressed: () {
                              partyController.addUpPartyDetailsToLocal(
                                  partisanship[index],
                                  PartyDetailEnums.partisanship);
                            },
                          ),
                        ),
                      ],
                    );
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),

                ///party affiliation dropdown
                CommonDropdownFormField(
                  label: AppTexts.partyAffiliation,
                  value: partyController
                      .localAddParty.value.partyDetails.partyAffiliation,
                  isRequired: true,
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
                        value, PartyDetailEnums.partyAffiliation);
                    return null;
                  },
                  onSaved: (dynamic value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.partyAffiliation);
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  label: AppTexts.organizationIdeology,
                  isRequired: true,
                  hintText: Text(
                    "Ideology",
                    style: AppTextStyle.captionRegular.copyWith(
                        color: AppColors.generalOnDisabled, fontSize: 10.sp),
                  ),
                  items: Get.find<AppConfigController>()
                      .organizationIdeology
                      .map((GlobalPartyLevelModel item) =>
                          DropdownMenuItem<GlobalPartyLevelModel>(
                            value: item,
                            child: Text(
                              item.name ?? "",
                              style: AppTextStyle.bodyNormalRegular
                                  .copyWith(fontSize: 16.sp),
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  value:
                      partyController.localAddParty.value.partyDetails.ideology,
                  onChanged: (dynamic value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.organizationIdeology);
                    return null;
                  },
                  validator: (dynamic value) {
                    return simpleValidator(value?.name, null);
                  },
                  onSaved: (dynamic value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.organizationIdeology);
                    return null;
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonDropdownFormField(
                  label: AppTexts.typeOfOrganization,
                  isRequired: true,
                  items: Get.find<AppConfigController>()
                      .organizationTypes
                      .map((GlobalPartyLevelModel item) =>
                          DropdownMenuItem<GlobalPartyLevelModel>(
                            value: item,
                            child: Text(
                              item.name ?? "",
                              style: AppTextStyle.bodyNormalRegular
                                  .copyWith(fontSize: 16.sp),
                              // overflow: TextOverflow.ellipsis,
                            ),
                          ))
                      .toList(),
                  value: partyController
                      .localAddParty.value.partyDetails.organizationType,
                  onChanged: (dynamic value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.typeOfOrganization);
                    return null;
                  },
                  onSaved: (dynamic value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.typeOfOrganization);
                    return null;
                  },
                  validator: (value) {
                    return simpleValidator(value?.name, null);
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                  initialText: partyController
                          .localAddParty.value.partyDetails.address ??
                      Get.find<UserController>().currentAddress.value,
                  isRequired: true,
                  hintText: "Arizona,USA",
                  outerLabelText: AppTexts.address,
                  onSaved: (value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.address);
                  },
                  validator: (value) {
                    return simpleValidator(value, null);
                  },
                  onChanged: (value) {
                    partyController.addUpPartyDetailsToLocal(
                        value, PartyDetailEnums.address);
                  },
                  suffixOnTap: () {
                    Get.find<UserController>().getCurrentPosition();
                  },
                  suffixSvg: AppAssets.marker,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.about,
                    isRequired: false,
                    hintText: AppTexts.writeHere,
                    minLines: 5,
                    maxLines: 5,
                    initialText:
                        partyController.localAddParty.value.partyDetails.about,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.about);
                    },
                    validator: (value) {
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
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.missionStatement,
                    isRequired: false,
                    hintText: AppTexts.writeHere,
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
                      return null;
                    },
                    onChanged: (value) {
                      partyController.addUpPartyDetailsToLocal(
                          value, PartyDetailEnums.missionStatement);
                    },
                    filled: false),
                if (showAppBar == true)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: MainButton(
                            onTap: () {
                              if (partyController.validatePartyDetailsForm()) {
                                if (showAppBar ?? false) {
                                  if (partyController
                                      .partyDetailsFormKey.currentState!
                                      .validate()) {
                                    partyController
                                        .partyDetailsFormKey.currentState!
                                        .save();
                                    partyController.localAddParty.value
                                            .currentPartyId =
                                        partyController.selectedPartyId.value;
                                    partyController
                                        .updateOrganizationDetailsRequest(
                                            partyController
                                                .localAddParty.value);
                                  }
                                }
                              }
                            },
                            isActive: true,
                            padding: EdgeInsets.symmetric(
                                horizontal: 20.w, vertical: 8.5.h),
                            title: AppTexts.update),
                      ),
                    ],
                  ),
                WidgetSpacer(
                  height: Platform.isIOS ? 42 : 16.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
