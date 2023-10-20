import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/add_politician/politician_name_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/common_radio_tile/common_radio_tile.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticianOfficialInfo extends StatelessWidget {
  final bool? showAppBar;

  const PoliticianOfficialInfo({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansController) {
      log("country code => ${politiciansController.localPoliticianModel.value.officialInfo?.phoneNumber?.split('-').first}");
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
                centerTitle: false,
                title: showAppBar == true
                    ? politiciansController.politicianDetail?.page?.displayName
                    : null)
            : null,
        body: Form(
          key: politiciansController.politicianOfficialKey,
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
                        AppTexts.officialInformation,
                        style: AppTextStyle.headingsH5
                            .copyWith(fontSize: 24.sp, height: 1.6),
                      ),
                    ],
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.about,
                      hintText: AppTexts.message,
                      isRequired: true,
                      minLines: 8,
                      maxLines: 15,
                      initialText: politiciansController
                          .localPoliticianModel.value.officialInfo?.about,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        politiciansController.addUpPoliticianOfficialInfo(
                            value, PoliticianOfficialInfoEnums.about);
                      },
                      validator: (value) {
                        return simpleValidator(value, null);
                      },
                      onChanged: (value) {
                        politiciansController.addUpPoliticianOfficialInfo(
                            value, PoliticianOfficialInfoEnums.about);
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  //first name field
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.email,
                      isRequired: false,
                      hintText: "e.g. johndoe@gmail.com",
                      capitalization: TextCapitalization.none,
                      initialText: politiciansController
                          .localPoliticianModel.value.officialInfo?.email,
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        politiciansController.addUpPoliticianOfficialInfo(
                            value, PoliticianOfficialInfoEnums.email);
                      },
                      validator: (value) {
                        if (value?.isEmpty ?? true) {
                          return null;
                        } else {
                          return emailValidator(value, AppTexts.emailIsRequired);
                        }
                      },
                      onChanged: (value) {
                        politiciansController.addUpPoliticianOfficialInfo(
                            value, PoliticianOfficialInfoEnums.email);
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  GestureDetector(
                    onTap: () {
                      politiciansController.openCalender(context);
                    },
                    child: CommonTextFieldNewWithLabel(
                      controller: politiciansController.dobController,
                      outerLabelText: AppTexts.dateOfBirth,
                      capitalization: TextCapitalization.none,
                      isRequired: true,
                      hintText: "Nov 01,1986",
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        politiciansController.addUpPoliticianOfficialInfo(
                            value, PoliticianOfficialInfoEnums.dateOfBirth);
                      },
                      onChanged: (value) {
                        politiciansController.addUpPoliticianOfficialInfo(
                            value, PoliticianOfficialInfoEnums.dateOfBirth);
                      },
                      validator: (value) {
                        return simpleValidator(
                            politiciansController
                                .localPoliticianModel.value.officialInfo?.dateOfBirth,
                            null);
                      },
                      suffixOnTap: () {
                        politiciansController.openCalender(context);
                      },
                      filled: false,
                      enabled: false,
                      suffixSvg: AppAssets.calender,
                    ),
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  PhoneFieldWidgets.phoneFieldLabel(),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  IntlPhoneField(
                    disableLengthCheck: true,
                    initialCountryCode: (politiciansController.localPoliticianModel.value
                                .officialInfo?.phoneNumber?.isNotEmpty ??
                            false)
                        ? Get.find<AppConfigController>().getCountryCodeFromDialCode(
                            politiciansController
                                    .localPoliticianModel.value.officialInfo?.phoneNumber
                                    ?.split('-')
                                    .first ??
                                "")
                        : null,
                    initialValue: politiciansController
                        .localPoliticianModel.value.officialInfo?.phoneNumber
                        ?.split('-')
                        .last,
                    languageCode: "en",
                    pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                    keyboardType: TextInputType.number,
                    inputFormatters: phoneInputFormatters(),
                    decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
                    validator: (value) {
                      return phoneValidator(value?.completeNumber, null);
                    },
                    onChanged: (value) {
                      if (value.number.isNotEmpty) {
                        politiciansController.addUpPoliticianOfficialInfo(
                            "${value.countryCode}-${value.number}",
                            PoliticianOfficialInfoEnums.phoneNumber);
                      }
                    },
                    onSaved: (value) {
                      if (value?.number.isNotEmpty ?? false) {
                        politiciansController.addUpPoliticianOfficialInfo(
                            "${value?.countryCode}-${value?.number}",
                            PoliticianOfficialInfoEnums.phoneNumber);
                      }
                    },
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.address,
                    isRequired: false,
                    capitalization: TextCapitalization.none,
                    initialText: politiciansController
                            .localPoliticianModel.value.officialInfo?.streetAddress ??
                        Get.find<UserController>().currentAddress.value,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.streetAddress);
                    },
                    validator: (value) {
                      if (value?.isEmpty ?? true) {
                        return null;
                      } else {
                        return simpleValidator(value, null);
                      }
                    },
                    suffixOnTap: () {
                      Get.find<UserController>().getCurrentPosition();
                    },
                    onChanged: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.streetAddress);
                    },
                    filled: false,
                    suffixSvg: AppAssets.marker,
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  PhoneFieldWidgets.phoneFieldLabel(labelText: AppTexts.gender),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  CommonRadioTile(
                      selectedValue: politiciansController.gender.value,
                      radioButtonValue: AppTexts.male,
                      isImageRequired: false,
                      onPressed: () {
                        politiciansController.updateGenderSelection(AppTexts.male);
                        politiciansController.addUpPoliticianOfficialInfo(
                            AppTexts.male, PoliticianOfficialInfoEnums.gender);
                      }),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  CommonRadioTile(
                      selectedValue: politiciansController.gender.value,
                      radioButtonValue: AppTexts.female,
                      isImageRequired: false,
                      onPressed: () {
                        politiciansController.updateGenderSelection(AppTexts.female);
                        politiciansController.addUpPoliticianOfficialInfo(
                            AppTexts.female, PoliticianOfficialInfoEnums.gender);
                      }),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  CommonRadioTile(
                      selectedValue: politiciansController.gender.value,
                      radioButtonValue: AppTexts.other,
                      isImageRequired: false,
                      onPressed: () {
                        politiciansController.updateGenderSelection(AppTexts.other);
                        politiciansController.addUpPoliticianOfficialInfo(
                            AppTexts.other, PoliticianOfficialInfoEnums.gender);
                      }),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.officialSite,
                    isRequired: false,
                    hintText: "https://www.exofficialwebsite.com",
                    capitalization: TextCapitalization.none,
                    initialText: politiciansController
                        .localPoliticianModel.value.officialInfo?.officialWebsite,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.officialWebsite);
                    },
                    validator: (value) {
                      ///TODO fo politician official site validator
                      return null;
                    },
                    onChanged: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.officialWebsite);
                    },
                    filled: false,
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.facebookLink,
                    isRequired: false,
                    hintText: "https://www.facebook.com/username",
                    capitalization: TextCapitalization.none,
                    initialText: politiciansController
                        .localPoliticianModel.value.officialInfo?.facebookLink,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.facebookLink);
                    },
                    validator: (value) {
                      ///TODO fo politician facebook link validator
                      return null;
                    },
                    onChanged: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.facebookLink);
                    },
                    filled: false,
                    prefixSvg: AppAssets.fbIconWithoutCircle,
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.twitterLink,
                    isRequired: false,
                    hintText: "https://www.twitter.com/username",
                    capitalization: TextCapitalization.none,
                    initialText: politiciansController
                        .localPoliticianModel.value.officialInfo?.twitterLink,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.twitterLink);
                    },
                    validator: (value) {
                      ///TODO fo politician twitter link validator
                      return null;
                    },
                    onChanged: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.twitterLink);
                    },
                    filled: false,
                    prefixSvg: AppAssets.twitterIcon,
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.linkedInLink,
                    isRequired: false,
                    hintText: "https://www.linkedin.com/in/username",
                    capitalization: TextCapitalization.none,
                    initialText: politiciansController
                        .localPoliticianModel.value.officialInfo?.linkedinLink,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.linkedInLink);
                    },
                    validator: (value) {
                      ///TODO fo politician linkedin link validator
                      return null;
                    },
                    onChanged: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.linkedInLink);
                    },
                    filled: false,
                    prefixSvg: AppAssets.linkedIcon,
                  ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.youTubeLink,
                    isRequired: false,
                    hintText: "https://www.youtube.com/user/username",
                    capitalization: TextCapitalization.none,
                    initialText: politiciansController
                        .localPoliticianModel.value.officialInfo?.youtubeLink,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.youtubeLink);
                    },
                    validator: (value) {
                      ///TODO fo politician youtube link validator
                      return null;
                    },
                    onChanged: (value) {
                      politiciansController.addUpPoliticianOfficialInfo(
                          value, PoliticianOfficialInfoEnums.youtubeLink);
                    },
                    filled: false,
                    prefixWidget: Padding(
                      padding: EdgeInsets.symmetric(horizontal: 8.w),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          ImageDisplayComponent(
                            imagePath: AppAssets.youtubeIcon,
                            fit: BoxFit.contain,
                            height: 16.h,
                            width: 25.w,
                          ),
                        ],
                      ),
                    ),
                  ),

                  if (showAppBar == true)
                    WidgetSpacer(
                      height: 24.h,
                    ),
                  if (showAppBar == true)
                    SizedBox(
                      height: 52.h,
                      width: double.infinity,
                      child: MainButton(
                          onTap: () {
                            if (politiciansController
                                .validatePoliticianOfficialInfoForm()) {
                              if (politiciansController.localPoliticianModel.value
                                      .officialInfo?.isUpdate ??
                                  false) {
                                if (politiciansController
                                    .politicianOfficialKey.currentState!
                                    .validate()) {
                                  politiciansController
                                      .politicianOfficialKey.currentState!
                                      .save();
                                  politiciansController.localPoliticianModel.value.id =
                                      politiciansController.currentPoliticianId.value;
                                  politiciansController.localPoliticianModel.value
                                      .politicianNames = PoliticianNameMD();
                                  politiciansController.localPoliticianModel.value
                                          .politicianNames?.firstName =
                                      politiciansController.politicianDetail?.firstName;
                                  politiciansController.localPoliticianModel.value
                                          .politicianNames?.lastName =
                                      politiciansController.politicianDetail?.lastName;
                                  politiciansController
                                      .updatePoliticianOfficialInfoRequest(
                                          politiciansController
                                              .localPoliticianModel.value,
                                          fromProfile: true);
                                }
                              }
                            }
                          },
                          isActive: politiciansController
                              .checkForPoliticianOfficialInfoUpdateButtonState(),
                          padding:
                              EdgeInsets.symmetric(horizontal: 20.w, vertical: 8.5.h),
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
