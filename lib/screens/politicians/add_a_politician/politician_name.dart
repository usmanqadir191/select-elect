import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/add_politician/official_info_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticianName extends StatelessWidget {
  final bool? showAppBar;

  const PoliticianName({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
                centerTitle: false,
                title: showAppBar == true
                    ? politicianController.politicianDetail?.page?.displayName
                    : null)
            : null,
        body: Form(
          key: politicianController.politicianNamesKey,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.w),
            child: SingleChildScrollView(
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
                        AppTexts.politicianName,
                        style: AppTextStyle.headingsH5
                            .copyWith(fontSize: 24.sp, height: 1.6),
                      ),
                    ],
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.prefix,
                      isRequired: false,
                      hintText: "Mr",
                      initialText: politicianController
                          .localPoliticianModel.value.politicianNames?.prefix,
                      capitalization: TextCapitalization.words,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      inputType: TextInputType.name,
                      onSaved: (value) {
                        politicianController.updatePoliticianNames(
                            value, PoliticianNameEnums.prefix);
                      },
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return null;
                        } else {
                          return simpleValidator(value!, null);
                        }
                      },
                      onChanged: (value) {
                        politicianController.updatePoliticianNames(
                            value, PoliticianNameEnums.prefix);
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  //first name field
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.firstName,
                      isRequired: true,
                      enabled: true,
                      hintText: "John",
                      capitalization: TextCapitalization.words,
                      initialText: politicianController.localPoliticianModel
                          .value.politicianNames?.firstName,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      inputType: TextInputType.name,
                      onSaved: (value) {
                        politicianController.updatePoliticianNames(
                            value, PoliticianNameEnums.firstName);
                      },
                      validator: (value) {
                        return simpleValidator(value ?? "", null);
                      },
                      onChanged: (value) {
                        politicianController.updatePoliticianNames(
                            value, PoliticianNameEnums.firstName);
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.middleName,
                      capitalization: TextCapitalization.words,
                      isRequired: false,
                      hintText: "Anderson",
                      inputType: TextInputType.name,
                      initialText: politicianController.localPoliticianModel
                          .value.politicianNames?.middleName,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        politicianController.updatePoliticianNames(
                            value, PoliticianNameEnums.middleName);
                      },
                      onChanged: (value) {
                        politicianController.updatePoliticianNames(
                            value, PoliticianNameEnums.middleName);
                      },
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return null;
                        } else {
                          return simpleValidator(value!, null);
                        }
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.lastName,
                      isRequired: true,
                      enabled: true,
                      hintText: "Doe",
                      capitalization: TextCapitalization.none,
                      inputType: TextInputType.name,
                      initialText: politicianController
                          .localPoliticianModel.value.politicianNames?.lastName,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        politicianController.updatePoliticianNames(
                            value, PoliticianNameEnums.lastName);
                      },
                      validator: (value) {
                        return simpleValidator(value!, null);
                      },
                      onChanged: (value) {
                        politicianController.updatePoliticianNames(
                            value, PoliticianNameEnums.lastName);
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.suffix,
                      isRequired: false,
                      hintText: "Jr.",
                      capitalization: TextCapitalization.none,
                      inputType: TextInputType.name,
                      initialText: politicianController
                          .localPoliticianModel.value.politicianNames?.suffix,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        politicianController.updatePoliticianNames(
                            value, PoliticianNameEnums.suffix);
                      },
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return null;
                        } else {
                          return simpleValidator(value!, null);
                        }
                      },
                      onChanged: (value) {
                        politicianController.updatePoliticianNames(
                            value, PoliticianNameEnums.suffix);
                      },
                      filled: false),
                  if (showAppBar == true)
                    WidgetSpacer(
                      height: 24.h,
                    ),
                  if (showAppBar == true)
                    SizedBox(
                      width: double.infinity,
                      child: MainButton(
                          onTap: () {
                            if (politicianController
                                .validatePoliticianNamesForm()) {
                              if (politicianController.localPoliticianModel
                                      .value.politicianNames?.isUpdate ??
                                  false) {
                                if (politicianController
                                    .politicianNamesKey.currentState!
                                    .validate()) {
                                  politicianController
                                      .politicianNamesKey.currentState!
                                      .save();
                                  politicianController.localPoliticianModel
                                      .value.officialInfo = OfficialInfoModel();
                                  politicianController.localPoliticianModel
                                          .value.officialInfo?.dateOfBirth =
                                      politicianController
                                          .politicianDetail?.dob;
                                  politicianController
                                          .localPoliticianModel.value.id =
                                      politicianController
                                          .currentPoliticianId.value;
                                  politicianController
                                      .updatePoliticianNamesRequest(
                                          politicianController
                                              .localPoliticianModel.value);
                                }
                              }
                            }
                          },
                          isActive: politicianController
                              .checkForPoliticianNamesUpdateButtonState(),
                          title: AppTexts.update),
                    ),
                  WidgetSpacer(
                    height: 40.h,
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }
}
