import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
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
              )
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
                    Text(
                      AppTexts.verifyDocuments,
                      style: AppTextStyle.headingsH5
                          .copyWith(fontSize: 24.sp, height: 1.6),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonRadioTile(
                  height: 28.h,
                  selectedValue: politiciansController
                          .localVerificationModel.value.value ??
                      "",
                  radioButtonValue: AppTexts.passport,
                  isImageRequired: false,
                  onPressed: () {
                    politiciansController.localVerificationModel.value.type =
                        AppTexts.passport;
                    politiciansController.localVerificationModel.value.value =
                        AppTexts.passport;
                    politiciansController.update();
                  },
                ),
                if (politiciansController.localVerificationModel.value.value ==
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
                  selectedValue: politiciansController
                          .localVerificationModel.value.value ??
                      "",
                  radioButtonValue: AppTexts.drivingLicense,
                  isImageRequired: false,
                  onPressed: () {
                    politiciansController.localVerificationModel.value.type =
                        AppTexts.drivingLicense;
                    politiciansController.localVerificationModel.value.value =
                        AppTexts.drivingLicense;
                    politiciansController.update();
                  },
                ),
                if (politiciansController.localVerificationModel.value.value ==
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
                  selectedValue: politiciansController
                          .localVerificationModel.value.value ??
                      "",
                  radioButtonValue: AppTexts.stateID,
                  isImageRequired: false,
                  onPressed: () {
                    politiciansController.localVerificationModel.value.type =
                        AppTexts.stateID;
                    politiciansController.localVerificationModel.value.value =
                        AppTexts.stateID;
                    politiciansController.update();
                  },
                ),
                if (politiciansController.localVerificationModel.value.value ==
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
                  selectedValue: politiciansController
                          .localVerificationModel.value.value ??
                      "",
                  radioButtonValue: AppTexts.skip,
                  isImageRequired: false,
                  onPressed: () {
                    politiciansController.localVerificationModel.value.type =
                        AppTexts.skip;
                    politiciansController.localVerificationModel.value.value =
                        AppTexts.skip;
                    politiciansController.update();
                  },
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
