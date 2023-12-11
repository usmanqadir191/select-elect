import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/campaign_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class CampaignDetails extends StatelessWidget {
  const CampaignDetails({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CampaignController>(builder: (campaignController) {
      return Scaffold(
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: campaignController.campaignDetailFormKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.campaignDetail,
                  style: AppTextStyle.headingsH5,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.campaignName,
                    isRequired: true,
                    hintText: "Name",
                    // initialText:
                    //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                    enabled: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.campaignName);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.campaignName);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.email,
                    isRequired: true,
                    hintText: "Email",
                    // initialText:
                    //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                    enabled: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.email);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.email);
                    },
                    filled: false),
                PhoneFieldWidgets.phoneFieldLabel(),
                WidgetSpacer(
                  height: 8.h,
                ),
                IntlPhoneField(
                  disableLengthCheck: true,
                  // initialCountryCode: (politiciansController
                  //     .localPoliticianModel
                  //     .value
                  //     .officialInfo
                  //     ?.phoneNumber
                  //     ?.isNotEmpty ??
                  //     false)
                  //     ? Get.find<AppConfigController>()
                  //     .getCountryCodeFromDialCode(politiciansController
                  //     .localPoliticianModel
                  //     .value
                  //     .officialInfo
                  //     ?.phoneNumber
                  //     ?.split('-')
                  //     .first ??
                  //     "")
                  //     : null,
                  // initialValue: politiciansController
                  //     .localPoliticianModel.value.officialInfo?.phoneNumber
                  //     ?.split('-')
                  //     .last,
                  languageCode: "en",
                  pickerDialogStyle:
                      PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                  keyboardType: TextInputType.number,
                  inputFormatters: phoneInputFormatters(),
                  decoration: PhoneFieldWidgets.phoneFieldInputDecoration(),
                  validator: (value) {
                    return phoneValidator(value?.completeNumber, null);
                  },
                  onChanged: (value) {
                    if (value.number.isNotEmpty) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          "${value.countryCode}-${value.number}",
                          AddCampaignDetailEnum.phoneNo);
                    }
                  },
                  onSaved: (value) {
                    if (value?.number.isNotEmpty ?? false) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          "${value?.countryCode}-${value?.number}",
                          AddCampaignDetailEnum.phoneNo);
                    }
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.websiteLink,
                    isRequired: false,
                    hintText: "Email",
                    // initialText:
                    //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                    enabled: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.website);
                    },
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.website);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.bankAccountNumber,
                    isRequired: false,
                    hintText: "Account Number",
                    // initialText:
                    //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                    enabled: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.bankAccount);
                    },
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.bankAccount);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.address,
                    isRequired: false,
                    hintText: "Address",
                    // initialText:
                    //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                    enabled: true,
                    suffixSvg: AppAssets.marker,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.address);
                    },
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.address);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.about,
                    isRequired: false,
                    hintText: AppTexts.writeHere,
                    // initialText:
                    //     vendorController.localAddVendor.value.vendorDetailModel?.vendorName,
                    enabled: true,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.about);
                    },
                    maxLines: 5,
                    minLines: 3,
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {
                      campaignController.addUpCampaignDetailToLocalModel(
                          value, AddCampaignDetailEnum.about);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 48.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
