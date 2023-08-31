import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class PartyVerifyDocument extends StatelessWidget {
  final bool? showAppBar;

  const PartyVerifyDocument({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyCon) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
              )
            : null,
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetSpacer(
                height: 8.h,
              ),
              Text(
                AppTexts.verifyDocuments,
                style: AppTextStyle.headingsH5,
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Text(
                AppTexts.provideAtLeastOne,
                style: AppTextStyle.bodySmallRegular
                    .copyWith(color: AppColors.generalSecondary),
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              CommonRadioTile(
                height: 28.h,
                selectedValue:
                    partyCon.localVerificationModel.value.documentType ?? "",
                title: AppTexts.passport,
                radioButtonValue: VerificationDocumentsEnums.passport_id.name,
                isImageRequired: false,
                onPressed: () {
                  partyCon.localVerificationModel.value.documentType =
                      VerificationDocumentsEnums.passport_id.name;
                  partyCon.update();
                },
              ),
              if (partyCon.localVerificationModel.value.documentType ==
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
                      hintText: AppTexts.passportId,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        partyCon.localVerificationModel.value.documentValue =
                            value;
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        partyCon.localVerificationModel.value.documentValue =
                            value;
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
                selectedValue:
                    partyCon.localVerificationModel.value.documentType ?? "",
                title: AppTexts.drivingLicense,
                radioButtonValue:
                    VerificationDocumentsEnums.driving_license_id.name,
                isImageRequired: false,
                onPressed: () {
                  partyCon.localVerificationModel.value.documentType =
                      VerificationDocumentsEnums.driving_license_id.name;
                  partyCon.update();
                },
              ),
              if (partyCon.localVerificationModel.value.documentType ==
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
                      hintText: AppTexts.drivingLicenceId,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        partyCon.localVerificationModel.value.documentValue =
                            value;
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        partyCon.localVerificationModel.value.documentValue =
                            value;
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
                selectedValue:
                    partyCon.localVerificationModel.value.documentType ?? "",
                title: AppTexts.stateID,
                radioButtonValue: VerificationDocumentsEnums.state_id.name,
                isImageRequired: false,
                onPressed: () {
                  partyCon.localVerificationModel.value.documentType =
                      VerificationDocumentsEnums.state_id.name;
                  partyCon.update();
                },
              ),
              if (partyCon.localVerificationModel.value.documentType ==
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
                      hintText: AppTexts.stateID,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        partyCon.localVerificationModel.value.documentValue =
                            value;
                        partyCon.update();
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        partyCon.localVerificationModel.value.documentValue =
                            value;
                        partyCon.update();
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
                selectedValue:
                    partyCon.localVerificationModel.value.documentType ?? "",
                radioButtonValue: AppTexts.skip,
                isImageRequired: false,
                onPressed: () {
                  partyCon.localVerificationModel.value.documentType =
                      AppTexts.skip;
                  partyCon.localVerificationModel.value.documentValue =
                      AppTexts.skip;
                  partyCon.update();
                },
              ),
              WidgetSpacer(
                height: 40.h,
              ),
            ],
          ),
        ),
      );
    });
  }
}
