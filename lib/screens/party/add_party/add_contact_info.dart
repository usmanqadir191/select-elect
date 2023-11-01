import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/screens/party/add_party/new_email.dart';
import 'package:select_elect/screens/party/add_party/new_phone_number.dart';

class AddContactInfoScreen extends StatelessWidget {
  final bool? showAppBar;

  const AddContactInfoScreen({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
                title: partyController.partyDetail?.name ?? "",
                centerTitle: false)
            : null,
        body: Form(
          key: partyController.partyContactInfoFormKey,
          child: SingleChildScrollView(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      AppTexts.contactInfo,
                      style: AppTextStyle.headingsH5,
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.officialSite,
                    isRequired: false,
                    hintText: "https://www.exofficialwebsite.com",
                    initialText: partyController
                        .localAddParty.value.partyContactInfo?.officialWebsite,
                    capitalization: TextCapitalization.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      partyController.addUpPartyContactInfoToLocal(
                          value, PartyContactInfoEnums.officialWebsite);
                    },
                    validator: (value) {
                      ///TODO of politician prefix validator
                      return null;
                    },
                    onChanged: (value) {
                      partyController.addUpPartyContactInfoToLocal(
                          value, PartyContactInfoEnums.officialWebsite);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.facebookLink,
                    isRequired: false,
                    hintText: "https://www.facebook.com/username",
                    initialText: partyController
                        .localAddParty.value.partyContactInfo?.fbLink,
                    prefixSvg: AppAssets.fbIconWithoutCircle,
                    capitalization: TextCapitalization.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      partyController.addUpPartyContactInfoToLocal(
                          value, PartyContactInfoEnums.facebookLink);
                    },
                    validator: (value) {
                      ///TODO of politician prefix validator
                      return null;
                    },
                    onChanged: (value) {
                      partyController.addUpPartyContactInfoToLocal(
                          value, PartyContactInfoEnums.facebookLink);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.twitterLink,
                    isRequired: false,
                    hintText: "https://www.twitter.com/username",
                    initialText: partyController
                        .localAddParty.value.partyContactInfo?.twitterLink,
                    prefixSvg: AppAssets.twitterIcon,
                    capitalization: TextCapitalization.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      partyController.addUpPartyContactInfoToLocal(
                          value, PartyContactInfoEnums.twitterLink);
                    },
                    validator: (value) {
                      ///TODO of politician prefix validator
                      return null;
                    },
                    onChanged: (value) {
                      partyController.addUpPartyContactInfoToLocal(
                          value, PartyContactInfoEnums.twitterLink);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.linkedInLink,
                    isRequired: false,
                    initialText: partyController
                        .localAddParty.value.partyContactInfo?.linkedinLink,
                    hintText: "https://www.linkedin.com/in/username",
                    prefixSvg: AppAssets.linkedIcon,
                    capitalization: TextCapitalization.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      partyController.addUpPartyContactInfoToLocal(
                          value, PartyContactInfoEnums.linkedInLink);
                    },
                    validator: (value) {
                      ///TODO of politician prefix validator
                      return null;
                    },
                    onChanged: (value) {
                      partyController.addUpPartyContactInfoToLocal(
                          value, PartyContactInfoEnums.linkedInLink);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.youTubeLink,
                    isRequired: false,
                    hintText: "https://www.youtube.com/user/username",
                    initialText: partyController
                        .localAddParty.value.partyContactInfo?.ytLink,
                    prefixSvg: AppAssets.youtubeSvG,
                    capitalization: TextCapitalization.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      partyController.addUpPartyContactInfoToLocal(
                          value, PartyContactInfoEnums.youtubeLink);
                    },
                    validator: (value) {
                      ///TODO of politician prefix validator
                      return null;
                    },
                    onChanged: (value) {
                      partyController.addUpPartyContactInfoToLocal(
                          value, PartyContactInfoEnums.youtubeLink);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                Text(
                  AppTexts.emails,
                  style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                // CommonTextFieldNewWithLabel(
                //     outerLabelText: AppTexts.emails,
                //     isRequired: false,
                //     suffixSvg: AppAssets.delete,
                //     contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                //     onSaved: (value) {
                //       ///TODO of politician prefix on saved
                //     },
                //     validator: (value) {
                //       ///TODO of politician prefix validator
                //       return null;
                //     },
                //     onChanged: (value) {
                //       ///TODO of politician prefix on changed
                //     },
                //     filled: false),
                // WidgetSpacer(
                //   height: 8.h,
                // ),
                ListView.builder(
                  itemCount: partyController.emailLists.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    return Container(
                        margin: EdgeInsets.only(bottom: 8.h),
                        child: AddNewEmailField(
                          controller: partyController.emailLists[index],
                          index: index,
                        ));
                  },
                ),

                SizedBox(
                  width: 170.w,
                  child: MainButtonWithIcon(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    title: AppTexts.addEmail,
                    textColor: AppColors.primary,
                    iconPath: AppAssets.addPrimary,
                    iconColor: AppColors.primary,
                    iconHeight: 16.h,
                    iconWidth: 16.h,
                    isBefore: true,
                    color: Colors.transparent,
                    onTap: () {
                      partyController.addNewEmailField();
                    },
                    isActive: true,
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                  ),
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                PhoneFieldWidgets.phoneFieldLabel(
                    labelText: AppTexts.phoneNumbers),
                WidgetSpacer(
                  height: 8.h,
                ),
                ListView.builder(
                  itemCount: partyController.phoneList.length,
                  shrinkWrap: true,
                  physics: const NeverScrollableScrollPhysics(),
                  padding: EdgeInsets.zero,
                  itemBuilder: (context, index) {
                    return Container(
                        margin: EdgeInsets.only(bottom: 8.h),
                        child: AddNewPhoneNumber(
                          controller: partyController.phoneList[index],
                          index: index,
                        ));
                  },
                ),

                // IntlPhoneField(
                //   disableLengthCheck: true,
                //   pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                //   keyboardType: TextInputType.number,
                //   inputFormatters: phoneInputFormatters(),
                //   decoration: PhoneFieldWidgets.phoneFieldInputDecoration(
                //       contentPadding:
                //           EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h)),
                //   validator: (value) {
                //     return phoneValidator(value?.number, null);
                //   },
                //   onChanged: (value) {
                //     ///TODO of phone number on changed
                //   },
                //   onSaved: (value) {
                //     ///TODO fo phone number on saved
                //   },
                // ),
                WidgetSpacer(
                  height: 8.h,
                ),
                SizedBox(
                  width: 180.w,
                  child: MainButtonWithIcon(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    title: AppTexts.addPhone,
                    textColor: AppColors.primary,
                    iconPath: AppAssets.addPrimary,
                    iconColor: AppColors.primary,
                    iconHeight: 16.h,
                    iconWidth: 16.h,
                    isBefore: true,
                    color: Colors.transparent,
                    onTap: () {
                      partyController.addNewPhoneField();
                    },
                    isActive: true,
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 6.h),
                  ),
                ),

                if (showAppBar == true)
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: MainButton(
                            onTap: () {
                              if (partyController
                                  .validatePartyContactInfoForm()) {
                                if (showAppBar ?? false) {
                                  if (partyController
                                      .partyContactInfoFormKey.currentState!
                                      .validate()) {
                                    partyController
                                        .partyContactInfoFormKey.currentState!
                                        .save();
                                    partyController.localAddParty.value
                                            .currentPartyId =
                                        partyController.selectedPartyId.value;
                                    if (partyController.isParty.isTrue) {
                                      partyController
                                          .updatePartyContactInfoRequest(
                                              partyController
                                                  .localAddParty.value);
                                    } else {
                                      partyController
                                          .updateOrganizationContactsInfoRequest(
                                              partyController
                                                  .localAddParty.value);
                                    }
                                  }
                                }
                              }
                            },
                            isActive: true,
                            title: AppTexts.update),
                      ),
                      WidgetSpacer(
                        height: Platform.isIOS ? 40.h : 16.h,
                      ),
                    ],
                  ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
