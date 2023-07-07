import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_content.dart';
import 'package:select_elect/screens/home_politician_profile/component/volunteer_type.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PoliticianVolunteer extends StatelessWidget {
  const PoliticianVolunteer({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(
            showBackButton: true,
            centerTitle: false,
            title: AppTexts.becomeAVolunteer,
            actions: [
              UnconstrainedBox(
                child: MainButton(
                  height: 40.h,
                  width: 66.w,
                  title: AppTexts.submit,
                  isActive: true,
                  textColor: AppColors.background,
                  onTap: () {},
                ),
              ),
              WidgetSpacer(
                width: 16.w,
              )
            ]),
        body: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetSpacer(
                height: 16.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: const PoliticianProfileContents(
                    profileImage: AssetNames.candidate,
                    partyName: "DEMOCRATS",
                    politicianName: "Joseph R. Biden",
                    position: "President of the United States",
                    positionDate: "(Jan 20, 2021 – Present)"),
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 16.w),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CommonTextFieldNewWithLabel(
                        outerLabelText: AppTexts.firstName,
                        hintText: "",
                        isRequired: true,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                        onSaved: (value) {
                          ///TODO of email on saved
                        },
                        validator: (value) {
                          return simpleValidator(value, null);
                        },
                        filled: false),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    CommonTextFieldNewWithLabel(
                        outerLabelText: AppTexts.lastName,
                        hintText: "",
                        isRequired: true,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                        onSaved: (value) {
                          ///TODO of email on saved
                        },
                        validator: (value) {
                          return simpleValidator(value, null);
                        },
                        filled: false),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    CommonTextFieldNewWithLabel(
                        outerLabelText: AppTexts.email,
                        hintText: "",
                        isRequired: true,
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                        onSaved: (value) {
                          ///TODO of email on saved
                        },
                        validator: (value) {
                          return emailValidator(value, null);
                        },
                        filled: false),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    PhoneFieldWidgets.phoneFieldLabel(
                        labelText: AppTexts.phoneNumber, isRequired: true),
                    WidgetSpacer(
                      height: 8.h,
                    ),
                    IntlPhoneField(
                      disableLengthCheck: true,
                      pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                      keyboardType: TextInputType.number,
                      inputFormatters: phoneInputFormatters(),
                      decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    const Text(
                      AppTexts.selectVolunteerType,
                      style: AppTextStyle.bodySmallMedium,
                    ),
                    WidgetSpacer(
                      height: 8.h,
                    ),
                    Wrap(
                      children: volunteerTypeList.map((e) {
                        var index = volunteerTypeList.indexOf(e);

                        return GestureDetector(
                            onTap: () {
                              homeController.updateSelectedType(e);
                            },
                            child: VolunteerTypes(
                              type: e,
                              bgColor: e == homeController.selectType.value
                                  ? AppColors.primary
                                  : AppColors.white,
                              textColor: e == homeController.selectType.value
                                  ? AppColors.white
                                  : AppColors.generalPrimary,
                              borderColor: e == homeController.selectType.value
                                  ? AppColors.primary
                                  : AppColors.generalTertiary,
                            ));
                      }).toList(),
                    ),
                    // WidgetSpacer(
                    //   height: 8.h,
                    // ),
                    CommonTextFieldNewWithLabel(
                        outerLabelText: '',
                        showLabel: false,
                        hintText: "Other",
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                        onSaved: (value) {
                          ///TODO of email on saved
                        },
                        validator: (value) {
                          return simpleValidator(value, null);
                        },
                        filled: false),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    CommonTextFieldNewWithLabel(
                        outerLabelText: AppTexts.message,
                        hintText: "",
                        contentPadding:
                            EdgeInsets.symmetric(horizontal: 12.sp, vertical: 12.sp),
                        onSaved: (value) {
                          ///TODO of email on saved
                        },
                        validator: (value) {
                          return simpleValidator(value, null);
                        },
                        maxLines: 4,
                        filled: false),
                    WidgetSpacer(
                      height: 40.h,
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
        bottomNavigationBar: Container(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          decoration: BoxDecoration(color: AppColors.white, boxShadow: [
            BoxShadow(
                color: AppColors.primary.withOpacity(0.16),
                blurRadius: 24,
                spreadRadius: 0,
                offset: const Offset(0, -8))
          ]),
          height: 96.h,
          child: Column(
            children: [
              MainButton(
                title: AppTexts.submit,
                isActive: true,
                titleStyle: AppTextStyle.bodyNormalBold
                    .copyWith(fontSize: 16.sp, color: AppColors.background),
                onTap: () {
                  // Get.toNamed(routeHomeBallotResult);
                },
              ),
            ],
          ),
        ),
      );
    });
  }
}
