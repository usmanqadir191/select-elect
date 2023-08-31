import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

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
                    vendorCon.localVerificationModel.value.documentValue ?? "",
                radioButtonValue: AppTexts.passport,
                isImageRequired: false,
                onPressed: () {
                  vendorCon.localVerificationModel.value.documentType =
                      AppTexts.passport;
                  vendorCon.localVerificationModel.value.documentValue =
                      AppTexts.passport;
                  vendorCon.update();
                },
              ),
              if (vendorCon.localVerificationModel.value.documentValue ==
                  AppTexts.passport)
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
                      onSaved: (value) {},
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {},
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
                    vendorCon.localVerificationModel.value.documentValue ?? "",
                radioButtonValue: AppTexts.drivingLicense,
                isImageRequired: false,
                onPressed: () {
                  vendorCon.localVerificationModel.value.documentType =
                      AppTexts.drivingLicense;
                  vendorCon.localVerificationModel.value.documentValue =
                      AppTexts.drivingLicense;
                  vendorCon.update();
                },
              ),
              if (vendorCon.localVerificationModel.value.documentValue ==
                  AppTexts.drivingLicense)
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
                      onSaved: (value) {},
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {},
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
                    vendorCon.localVerificationModel.value.documentValue ?? "",
                radioButtonValue: AppTexts.stateID,
                isImageRequired: false,
                onPressed: () {
                  vendorCon.localVerificationModel.value.documentType =
                      AppTexts.stateID;
                  vendorCon.localVerificationModel.value.documentValue =
                      AppTexts.stateID;
                  vendorCon.update();
                },
              ),
              if (vendorCon.localVerificationModel.value.documentValue ==
                  AppTexts.stateID)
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
                      onSaved: (value) {},
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {},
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
                    vendorCon.localVerificationModel.value.documentValue ?? "",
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
