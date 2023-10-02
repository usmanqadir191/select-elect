import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class VerificationDocumentsScreen extends StatelessWidget {
  final bool? showAppBar;

  const VerificationDocumentsScreen({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
                title:
                    politiciansController.politicianDetail?.page?.displayName ??
                        "",
                centerTitle: false)
            : null,
        body: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                WidgetSpacer(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Expanded(
                      child: Text(
                        showAppBar == false
                            ? AppTexts.verifyDocuments
                            : AppTexts.verifyDocumentsChooseOne,
                        style: AppTextStyle.headingsH5
                            .copyWith(fontSize: 24.sp, height: 1.6),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonRadioTile(
                  height: 28.h,
                  selectedValue: politiciansController
                          .localVerificationModel.value.documentType ??
                      "",
                  title: AppTexts.passportId,
                  radioButtonValue: VerificationDocumentsEnums.passport_id.name,
                  isImageRequired: false,
                  onPressed: () {
                    politiciansController
                            .localVerificationModel.value.documentType =
                        VerificationDocumentsEnums.passport_id.name;
                    log(politiciansController
                        .localVerificationModel.value.documentType
                        .toString());
                    log(politiciansController
                            .politicianDetail?.page?.pageDocument?.documentType
                            .toString() ??
                        "");
                    politiciansController.update();
                  },
                ),
                if (politiciansController
                        .localVerificationModel.value.documentType ==
                    VerificationDocumentsEnums.passport_id.name)
                  Column(
                    children: [
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      CommonTextFieldNewWithLabel(
                        outerLabelText: "",
                        showLabel: false,
                        isRequired: false,
                        initialText: politiciansController.politicianDetail
                                    ?.page?.pageDocument?.documentType ==
                                VerificationDocumentsEnums.passport_id.name
                            ? politiciansController
                                .localVerificationModel.value.documentValue
                            : null,
                        hintText: AppTexts.passportId,
                        capitalization: TextCapitalization.none,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 12.h),
                        onSaved: (value) {
                          politiciansController.localVerificationModel.value
                              .documentValue = value?.trim();
                          politiciansController.update();
                        },
                        validator: (value) {
                          return null;
                        },
                        onChanged: (value) {
                          politiciansController.localVerificationModel.value
                              .documentValue = value?.trim();
                          politiciansController.update();
                        },
                        filled: false,
                      ),
                    ],
                  ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonRadioTile(
                  height: 28.h,
                  selectedValue: politiciansController
                          .localVerificationModel.value.documentType ??
                      "",
                  title: AppTexts.drivingLicense,
                  radioButtonValue:
                      VerificationDocumentsEnums.driving_license_id.name,
                  isImageRequired: false,
                  onPressed: () {
                    politiciansController
                            .localVerificationModel.value.documentType =
                        VerificationDocumentsEnums.driving_license_id.name;
                    log(politiciansController
                        .localVerificationModel.value.documentType
                        .toString());
                    log(politiciansController
                            .politicianDetail?.page?.pageDocument?.documentType
                            .toString() ??
                        "");
                    politiciansController.update();
                  },
                ),
                if (politiciansController
                        .localVerificationModel.value.documentType ==
                    VerificationDocumentsEnums.driving_license_id.name)
                  Column(
                    children: [
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      CommonTextFieldNewWithLabel(
                        outerLabelText: "",
                        showLabel: false,
                        isRequired: false,
                        initialText: politiciansController.politicianDetail
                                    ?.page?.pageDocument?.documentType ==
                                VerificationDocumentsEnums
                                    .driving_license_id.name
                            ? politiciansController
                                .localVerificationModel.value.documentValue
                            : null,
                        hintText: AppTexts.drivingLicenceId,
                        capitalization: TextCapitalization.none,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 12.h),
                        onSaved: (value) {
                          politiciansController.localVerificationModel.value
                              .documentValue = value?.trim();
                          politiciansController.update();
                        },
                        validator: (value) {
                          return null;
                        },
                        onChanged: (value) {
                          politiciansController.localVerificationModel.value
                              .documentValue = value?.trim();
                          politiciansController.update();
                        },
                        filled: false,
                      ),
                    ],
                  ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonRadioTile(
                  height: 28.h,
                  selectedValue: politiciansController
                          .localVerificationModel.value.documentType ??
                      "",
                  title: AppTexts.stateID,
                  radioButtonValue: VerificationDocumentsEnums.state_id.name,
                  isImageRequired: false,
                  onPressed: () {
                    politiciansController
                            .localVerificationModel.value.documentType =
                        VerificationDocumentsEnums.state_id.name;
                    log(politiciansController
                        .localVerificationModel.value.documentType
                        .toString());
                    log(politiciansController
                            .politicianDetail?.page?.pageDocument?.documentType
                            .toString() ??
                        "");
                    politiciansController.update();
                  },
                ),
                if (politiciansController
                        .localVerificationModel.value.documentType ==
                    VerificationDocumentsEnums.state_id.name)
                  Column(
                    children: [
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      CommonTextFieldNewWithLabel(
                        outerLabelText: "",
                        showLabel: false,
                        isRequired: false,
                        initialText: politiciansController.politicianDetail
                                    ?.page?.pageDocument?.documentType ==
                                VerificationDocumentsEnums.state_id.name
                            ? politiciansController
                                .localVerificationModel.value.documentValue
                            : null,
                        hintText: AppTexts.stateID,
                        capitalization: TextCapitalization.none,
                        contentPadding: EdgeInsets.symmetric(
                            horizontal: 12.w, vertical: 12.h),
                        onSaved: (value) {
                          politiciansController.localVerificationModel.value
                              .documentValue = value?.trim();
                          politiciansController.update();
                        },
                        validator: (value) {
                          return null;
                        },
                        onChanged: (value) {
                          politiciansController.localVerificationModel.value
                              .documentValue = value?.trim();
                          politiciansController.update();
                        },
                        filled: false,
                      ),
                    ],
                  ),
                if (showAppBar == false)
                  Column(
                    children: [
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      CommonRadioTile(
                        height: 28.h,
                        selectedValue: politiciansController
                                .localVerificationModel.value.documentType ??
                            "",
                        radioButtonValue: AppTexts.skip,
                        isImageRequired: false,
                        onPressed: () {
                          politiciansController.localVerificationModel.value
                              .documentType = AppTexts.skip;
                          politiciansController
                                  .localVerificationModel.value.documentValue =
                              politiciansController
                                  .localVerificationModel.value.documentValue;
                          politiciansController.update();
                        },
                      ),
                    ],
                  ),
                if (showAppBar == true)
                  WidgetSpacer(
                    height: 24.h,
                  ),
                if (showAppBar == true)
                  SizedBox(
                    width: double.infinity,
                    child: MainButton(
                        onTap: () {
                          if (politiciansController.localVerificationModel.value
                                      .documentValue !=
                                  null &&
                              politiciansController.localVerificationModel.value
                                      .documentValue !=
                                  AppTexts.skip) {
                            politiciansController
                                    .localVerificationModel.value.pageId =
                                politiciansController.currentPageId.value;
                            log("page id => ${politiciansController.currentPageId.value}");
                            politiciansController
                                .addUpdateVerificationDocumentsRequest(
                                    politiciansController
                                        .localVerificationModel.value,
                                    isUpdate: true);
                          }
                        },
                        isActive: politiciansController.localVerificationModel
                                    .value.documentValue !=
                                null
                            ? true
                            : false,
                        padding: EdgeInsets.symmetric(
                            horizontal: 20.w, vertical: 8.5.h),
                        title: AppTexts.sendRequest),
                  ),
                WidgetSpacer(
                  height: 40.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
