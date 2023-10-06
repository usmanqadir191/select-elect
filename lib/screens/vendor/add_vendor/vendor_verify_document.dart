import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

import '../../components/buttons/main_button.dart';

class VendorVerifyDocument extends StatelessWidget {
  final bool? showAppBar;

  const VendorVerifyDocument({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorCon) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
                title: "${vendorCon.vendorOrBusinessDetail?.name}",
                centerTitle: false)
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
                showAppBar == false
                    ? AppTexts.verifyDocuments
                    : AppTexts.verifyDocumentsChooseOne,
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
                    vendorCon.localVerificationModel.value.documentType ?? "",
                title: AppTexts.passportId,
                radioButtonValue: VerificationDocumentsEnums.passport_id.name,
                isImageRequired: false,
                onPressed: () {
                  vendorCon.localVerificationModel.value.documentType =
                      VerificationDocumentsEnums.passport_id.name;
                  vendorCon.update();
                },
              ),
              if (vendorCon.localVerificationModel.value.documentType ==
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
                      initialText: vendorCon
                                  .localVerificationModel.value.documentType ==
                              VerificationDocumentsEnums.passport_id.name
                          ? vendorCon.localVerificationModel.value.documentValue
                          : null,
                      hintText: AppTexts.passportId,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        vendorCon.localVerificationModel.value.documentValue =
                            value;
                        vendorCon.update();
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        vendorCon.localVerificationModel.value.documentValue =
                            value;
                        vendorCon.update();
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
                    vendorCon.localVerificationModel.value.documentType ?? "",
                title: AppTexts.drivingLicense,
                radioButtonValue:
                    VerificationDocumentsEnums.driving_license_id.name,
                isImageRequired: false,
                onPressed: () {
                  vendorCon.localVerificationModel.value.documentType =
                      VerificationDocumentsEnums.driving_license_id.name;
                  vendorCon.update();
                },
              ),
              if (vendorCon.localVerificationModel.value.documentType ==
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
                      initialText: vendorCon
                                  .localVerificationModel.value.documentType ==
                              VerificationDocumentsEnums.driving_license_id.name
                          ? vendorCon.localVerificationModel.value.documentValue
                          : null,
                      hintText: AppTexts.drivingLicenceId,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        vendorCon.localVerificationModel.value.documentValue =
                            value;
                        vendorCon.update();
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        vendorCon.localVerificationModel.value.documentValue =
                            value;
                        vendorCon.update();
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
                    vendorCon.localVerificationModel.value.documentType ?? "",
                title: AppTexts.stateID,
                radioButtonValue: VerificationDocumentsEnums.state_id.name,
                isImageRequired: false,
                onPressed: () {
                  vendorCon.localVerificationModel.value.documentType =
                      VerificationDocumentsEnums.state_id.name;
                  vendorCon.update();
                },
              ),
              if (vendorCon.localVerificationModel.value.documentType ==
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
                      initialText: vendorCon
                                  .localVerificationModel.value.documentType ==
                              VerificationDocumentsEnums.state_id.name
                          ? vendorCon.localVerificationModel.value.documentValue
                          : null,
                      hintText: AppTexts.stateID,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        vendorCon.localVerificationModel.value.documentValue =
                            value;
                        vendorCon.update();
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        vendorCon.localVerificationModel.value.documentValue =
                            value;
                        vendorCon.update();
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
                      selectedValue: vendorCon
                              .localVerificationModel.value.documentValue ??
                          "",
                      radioButtonValue: AppTexts.skip,
                      isImageRequired: false,
                      onPressed: () {
                        vendorCon.localVerificationModel.value.documentType =
                            AppTexts.skip;
                        vendorCon.localVerificationModel.value.documentValue =
                            AppTexts.skip;
                        vendorCon.update();
                      },
                    ),
                  ],
                ),
              if (showAppBar == true)
                Column(
                  children: [
                    WidgetSpacer(
                      height: 24.h,
                    ),
                    SizedBox(
                      width: double.infinity,
                      child: MainButton(
                          onTap: () {
                            if (vendorCon.localVerificationModel.value
                                        .documentValue !=
                                    null &&
                                vendorCon.localVerificationModel.value
                                        .documentValue !=
                                    AppTexts.skip) {
                              vendorCon.localVerificationModel.value.pageId =
                                  vendorCon.currentPageId!.value;
                              vendorCon.addUpdateVerificationDocumentsRequest(
                                  vendorCon.localVerificationModel.value,
                                  isUpdate: true);
                            }
                          },
                          isActive: vendorCon.localVerificationModel.value
                                      .documentValue !=
                                  null
                              ? true
                              : false,
                          padding: EdgeInsets.symmetric(
                              horizontal: 20.w, vertical: 8.5.h),
                          title: AppTexts.update),
                    ),
                  ],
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
