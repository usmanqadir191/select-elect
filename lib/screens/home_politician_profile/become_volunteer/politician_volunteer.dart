import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/home_politician_profile/component/politician_profile_content.dart';
import 'package:select_elect/screens/home_politician_profile/component/volunteer_type.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticianVolunteer extends StatelessWidget {
  final String? type;
  const PoliticianVolunteer({super.key, this.type});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return GetBuilder<StatesController>(builder: (statesController) {
        return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              showBackButton: true,
              centerTitle: false,
              title: (statesController.localVolunteerModel?.isUpdate ?? false)
                  ? AppTexts.editVolunteerDetails
                  : AppTexts.becomeAVolunteer,
              scrollUnderElevation: 4.0,
              actions: [
                UnconstrainedBox(
                  child: MainButton(
                    padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
                    title: AppTexts.submit,
                    isActive: true,
                    titleStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.white),
                    textColor: AppColors.background,
                    onTap: () {
                      closeKeyBoard(context);
                      if (statesController.statesFormKey.currentState!.validate()) {
                        statesController.statesFormKey.currentState!.save();
                        statesController.becomeAVolunteerRequest(
                          statesController.localVolunteerModel!,
                        );
                      }
                    },
                  ),
                ),
                WidgetSpacer(
                  width: 16.w,
                )
              ]),
          body: SingleChildScrollView(
            child: Form(
              key: statesController.statesFormKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: PoliticianProfileContents(
                        profileImage: statesController
                                .localVolunteerModel?.volunteerAbleModel?.profileImage ??
                            "",
                        partyName:
                            statesController.localVolunteerModel?.volunteerAbleModel?.partyName ??
                                "",
                        politicianName:
                            statesController.localVolunteerModel?.volunteerAbleModel?.displayName ??
                                "",
                        position: statesController.localVolunteerModel?.volunteerAbleModel
                                ?.currentOrLastPosition?.position?.positionName ??
                            "",
                        positionDate: statesController.localVolunteerModel?.volunteerAbleModel
                                    ?.currentOrLastPosition?.startYear !=
                                null
                            ? "(${statesController.localVolunteerModel?.volunteerAbleModel?.currentOrLastPosition?.startYear} – ${checkForIsContinue(statesController.localVolunteerModel?.volunteerAbleModel?.currentOrLastPosition?.endYear ?? "2012")})"
                            : ""),
                  ),
                  WidgetSpacer(
                    height: 24.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // CommonTextFieldNewWithLabel(
                        //     outerLabelText: AppTexts.firstName,
                        //     hintText: "",
                        //     isRequired: true,
                        //     contentPadding: EdgeInsets.symmetric(
                        //         horizontal: 12.sp, vertical: 12.sp),
                        //     onSaved: (value) {
                        //       statesController.localVolunteerModel?.firstName =
                        //           value;
                        //       statesController.update();
                        //     },
                        //     validator: (value) {
                        //       return simpleValidator(value, null);
                        //     },
                        //     onChanged: (value) {
                        //       statesController.localVolunteerModel?.firstName =
                        //           value;
                        //       statesController.update();
                        //     },
                        //     filled: false),
                        // WidgetSpacer(
                        //   height: 16.h,
                        // ),
                        // CommonTextFieldNewWithLabel(
                        //     outerLabelText: AppTexts.lastName,
                        //     hintText: "",
                        //     isRequired: true,
                        //     contentPadding: EdgeInsets.symmetric(
                        //         horizontal: 12.sp, vertical: 12.sp),
                        //     onSaved: (value) {
                        //       statesController.localVolunteerModel?.lastName =
                        //           value;
                        //       statesController.update();
                        //     },
                        //     validator: (value) {
                        //       return simpleValidator(value, null);
                        //     },
                        //     onChanged: (value) {
                        //       statesController.localVolunteerModel?.lastName =
                        //           value;
                        //       statesController.update();
                        //     },
                        //     filled: false),
                        // WidgetSpacer(
                        //   height: 16.h,
                        // ),
                        // CommonTextFieldNewWithLabel(
                        //     outerLabelText: AppTexts.email,
                        //     hintText: "",
                        //     isRequired: true,
                        //     contentPadding: EdgeInsets.symmetric(
                        //         horizontal: 12.sp, vertical: 12.sp),
                        //     onSaved: (value) {
                        //       statesController.localVolunteerModel?.email =
                        //           value;
                        //       statesController.update();
                        //     },
                        //     validator: (value) {
                        //       return emailValidator(value, null);
                        //     },
                        //     onChanged: (value) {
                        //       statesController.localVolunteerModel?.email =
                        //           value;
                        //       statesController.update();
                        //     },
                        //     filled: false),
                        // WidgetSpacer(
                        //   height: 16.h,
                        // ),
                        // PhoneFieldWidgets.phoneFieldLabel(
                        //     labelText: AppTexts.phoneNumber, isRequired: true),
                        // WidgetSpacer(
                        //   height: 8.h,
                        // ),
                        // IntlPhoneField(
                        //   disableLengthCheck: true,
                        //   pickerDialogStyle:
                        //       PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                        //   keyboardType: TextInputType.number,
                        //   inputFormatters: phoneInputFormatters(),
                        //   decoration:
                        //       PhoneFieldWidgets.phoneFieldInputDecoration(),
                        //   onChanged: (value) {
                        //     statesController.localVolunteerModel?.phoneNumber =
                        //         value.completeNumber;
                        //     statesController.update();
                        //   },
                        //   validator: (value) {
                        //     return simpleValidator(value?.number, null);
                        //   },
                        //   onSaved: (value) {
                        //     statesController.localVolunteerModel?.phoneNumber =
                        //         value?.completeNumber;
                        //     statesController.update();
                        //   },
                        // ),
                        WidgetSpacer(
                          height: 16.h,
                        ),
                        Text(
                          AppTexts.selectVolunteerType,
                          style: AppTextStyle.bodySmallMedium,
                        ),
                        WidgetSpacer(
                          height: 8.h,
                        ),
                        Wrap(
                          children: type == PageTypeEnums.Politician.name
                              ? Get.find<AppConfigController>().politicianWorkTypeList.map((e) {
                                  return GestureDetector(
                                      onTap: () {
                                        if (e.name == AppTexts.other) {
                                          statesController.localVolunteerModel?.isOtherSelected =
                                              !(statesController
                                                  .localVolunteerModel!.isOtherSelected!);
                                        }

                                        statesController.updateSelectedVolunteerTypes(e.id!);
                                      },
                                      child: VolunteerTypes(
                                        type: e.name! ?? "",
                                        bgColor: (statesController
                                                    .localVolunteerModel?.volunteerType
                                                    ?.contains(e.id) ??
                                                false)
                                            ? AppColors.primary
                                            : AppColors.white,
                                        textColor: (statesController
                                                    .localVolunteerModel?.volunteerType
                                                    ?.contains(e.id) ??
                                                false)
                                            ? AppColors.white
                                            : AppColors.generalPrimary,
                                        borderColor: (statesController
                                                    .localVolunteerModel?.volunteerType
                                                    ?.contains(e.id) ??
                                                false)
                                            ? AppColors.primary
                                            : AppColors.generalTertiary,
                                      ));
                                }).toList()
                              : type == PageTypeEnums.Political_Party.name
                                  ? Get.find<AppConfigController>().partyWorkTypeList.map((e) {
                                      return GestureDetector(
                                          onTap: () {
                                            if (e.name == AppTexts.other) {
                                              statesController
                                                      .localVolunteerModel?.isOtherSelected =
                                                  !(statesController
                                                      .localVolunteerModel!.isOtherSelected!);
                                            }

                                            statesController.updateSelectedVolunteerTypes(e.id!);
                                          },
                                          child: VolunteerTypes(
                                            type: e.name ?? "",
                                            bgColor: (statesController
                                                        .localVolunteerModel?.volunteerType
                                                        ?.contains(e.id) ??
                                                    false)
                                                ? AppColors.primary
                                                : AppColors.white,
                                            textColor: (statesController
                                                        .localVolunteerModel?.volunteerType
                                                        ?.contains(e.id) ??
                                                    false)
                                                ? AppColors.white
                                                : AppColors.generalPrimary,
                                            borderColor: (statesController
                                                        .localVolunteerModel?.volunteerType
                                                        ?.contains(e.id) ??
                                                    false)
                                                ? AppColors.primary
                                                : AppColors.generalTertiary,
                                          ));
                                    }).toList()
                                  : Get.find<AppConfigController>()
                                      .organizationWorkTypeList
                                      .map((e) {
                                      return GestureDetector(
                                          onTap: () {
                                            if (e.name == AppTexts.other) {
                                              statesController
                                                      .localVolunteerModel?.isOtherSelected =
                                                  !(statesController
                                                      .localVolunteerModel!.isOtherSelected!);
                                            }

                                            statesController.updateSelectedVolunteerTypes(e.id!);
                                          },
                                          child: VolunteerTypes(
                                            type: e.name ?? "",
                                            bgColor: (statesController
                                                        .localVolunteerModel?.volunteerType
                                                        ?.contains(e.id) ??
                                                    false)
                                                ? AppColors.primary
                                                : AppColors.white,
                                            textColor: (statesController
                                                        .localVolunteerModel?.volunteerType
                                                        ?.contains(e.id) ??
                                                    false)
                                                ? AppColors.white
                                                : AppColors.generalPrimary,
                                            borderColor: (statesController
                                                        .localVolunteerModel?.volunteerType
                                                        ?.contains(e.id) ??
                                                    false)
                                                ? AppColors.primary
                                                : AppColors.generalTertiary,
                                          ));
                                    }).toList(),
                        ),

                        if (statesController.localVolunteerModel!.isOtherSelected == true)
                          Column(
                            children: [
                              WidgetSpacer(
                                height: 2.h,
                              ),
                              CommonTextFieldNewWithLabel(
                                  outerLabelText: '',
                                  showLabel: false,
                                  hintText: AppTexts.other,
                                  contentPadding:
                                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                                  onSaved: (value) {
                                    statesController.localVolunteerModel?.otherVolunteerType =
                                        value;
                                    statesController.update();
                                  },
                                  validator: (value) {
                                    if (statesController.localVolunteerModel?.isOtherSelected ==
                                        true) {
                                      return simpleValidator(value, null);
                                    } else {
                                      return null;
                                    }
                                  },
                                  onChanged: (value) {
                                    statesController.localVolunteerModel?.otherVolunteerType =
                                        value;
                                    statesController.update();
                                  },
                                  filled: false),
                            ],
                          ),
                        WidgetSpacer(
                          height: 16.h,
                        ),
                        CommonTextFieldNewWithLabel(
                            outerLabelText: AppTexts.message,
                            hintText: "",
                            isRequired: true,
                            initialText: statesController.localVolunteerModel?.message,
                            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                            onSaved: (value) {
                              statesController.localVolunteerModel?.message = value;
                              statesController.update();
                            },
                            validator: (value) {
                              return simpleValidator(value, null);
                            },
                            onChanged: (value) {
                              statesController.localVolunteerModel?.message = value;
                              statesController.update();
                            },
                            maxLines: 4,
                            minLines: 4,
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
          ),
        );
      });
    });
  }
}
