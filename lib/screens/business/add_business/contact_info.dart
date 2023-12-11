import 'dart:developer';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/add_vendor/add_vendor_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddVendorContactInfoScreen extends StatelessWidget {
  final bool? showAppBar;

  const AddVendorContactInfoScreen({super.key, this.showAppBar});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<VendorController>(builder: (vendorController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                showBackButton: true,
              )
            : null,
        body: Form(
          key: vendorController.vendorContactInfoFormKey,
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
                    initialText:
                        vendorController.vendorOrBusinessDetail?.page?.websiteLink,
                    capitalization: TextCapitalization.none,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    onSaved: (value) {
                      vendorController.addUpVendorContactInfoToLocal(
                          value, VendorContactInfoEnums.officialWebsite);
                    },
                    validator: (value) {
                      return null;
                    },
                    onChanged: (value) {
                      vendorController.addUpVendorContactInfoToLocal(
                          value, VendorContactInfoEnums.officialWebsite);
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
                  initialCountryCode: (vendorController.localAddVendor.value
                              .vendorContactInfo?.phone?.isNotEmpty ??
                          false)
                      ? vendorController.containsUSACountryCode(vendorController
                              .localAddVendor.value.vendorContactInfo!.phone![0]
                              .toString())
                          ? "US"
                          : null
                      : null,
                  disableLengthCheck: true,
                  initialValue: (vendorController.localAddVendor.value.vendorContactInfo
                              ?.phone?.isNotEmpty ??
                          false)
                      ? vendorController.localAddVendor.value.vendorContactInfo!.phone![0]
                      : null,
                  pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                  keyboardType: TextInputType.number,
                  inputFormatters: phoneInputFormatters(),
                  decoration: PhoneFieldWidgets.phoneFieldInputDecoration(
                      contentPadding:
                          EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h)),
                  validator: (value) {
                    return phoneValidator(value?.completeNumber, null);
                  },
                  onChanged: (value) {
                    if (value.number.isNotEmpty) {
                      vendorController.addUpVendorContactInfoToLocal(
                          value.completeNumber, VendorContactInfoEnums.phone);
                    }
                  },
                  onSaved: (value) {
                    if (value?.number != null && value?.number.isNotEmpty == true) {
                      vendorController.addUpVendorContactInfoToLocal(
                          value?.completeNumber, VendorContactInfoEnums.phone);
                    }
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                    outerLabelText: AppTexts.address,
                    hintText: "Arizona, USA",
                    isRequired: true,
                    initialText: showAppBar == true
                        ? vendorController.localAddVendor.value.vendorContactInfo?.address
                        : Get.find<UserController>().currentAddress.value,
                    contentPadding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                    suffixSvg: AppAssets.marker,
                    suffixOnTap: () {
                      Get.find<UserController>().getCurrentPosition();
                    },
                    onSaved: (value) {
                      vendorController.addUpVendorContactInfoToLocal(
                          value, VendorContactInfoEnums.address);
                    },
                    validator: (value) {
                      return simpleValidator(value, null);
                    },
                    onChanged: (value) {
                      vendorController.addUpVendorContactInfoToLocal(
                          value, VendorContactInfoEnums.address);
                    },
                    filled: false),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.email,
                      isRequired: true,
                      hintText: "e.g. johndoe@gmail.com",
                      initialText: (vendorController.localAddVendor.value
                                  .vendorContactInfo?.emails?.isNotEmpty ??
                              false)
                          ? vendorController.localAddVendor.value
                              .vendorContactInfo!.emails![0]
                          : null,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.email);
                      },
                      validator: (value) {
                        return emailValidator(value, null);
                      },
                      onChanged: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.email);
                      },
                      filled: false),
                // CommonTextFieldNewWithLabel(
                //     outerLabelText: AppTexts.email,
                //     isRequired: true,
                //     hintText: "e.g. johndoe@gmail.com",
                //     initialText: (vendorController.localAddVendor.value.vendorContactInfo
                //                 ?.emails?.isNotEmpty ??
                //             false)
                //         ? vendorController
                //             .localAddVendor.value.vendorContactInfo!.phone![0]
                //         : null,
                //     pickerDialogStyle:
                //         PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                //     keyboardType: TextInputType.number,
                //     inputFormatters: phoneInputFormatters(),
                //     decoration: PhoneFieldWidgets.phoneFieldInputDecoration(
                //         contentPadding: EdgeInsets.symmetric(
                //             horizontal: 16.w, vertical: 16.h)),
                //     validator: (value) {
                //       return phoneValidator(value?.completeNumber, null);
                //     },
                //     onChanged: (value) {
                //       if (value.number.isNotEmpty) {
                //         vendorController.addUpVendorContactInfoToLocal(
                //             value.completeNumber, VendorContactInfoEnums.phone);
                //       }
                //     },
                //     onSaved: (value) {
                //       if (value?.number != null &&
                //           value?.number.isNotEmpty == true) {
                //         vendorController.addUpVendorContactInfoToLocal(
                //             value?.completeNumber,
                //             VendorContactInfoEnums.phone);
                //       }
                //     },
                //   ),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.address,
                      hintText: "Arizona, USA",
                      isRequired: true,
                      initialText: vendorController.localAddVendor.value
                              .vendorContactInfo?.address ??
                          Get.find<UserController>().currentAddress.value,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      suffixSvg: AppAssets.marker,
                      suffixOnTap: () {
                        Get.find<UserController>().getCurrentPosition();
                      },
                      onSaved: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.address);
                      },
                      validator: (value) {
                        return simpleValidator(value, null);
                      },
                      onChanged: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.address);
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.email,
                      isRequired: true,
                      hintText: "e.g. johndoe@gmail.com",
                      initialText: (vendorController.localAddVendor.value
                                  .vendorContactInfo?.emails?.isNotEmpty ??
                              false)
                          ? vendorController.localAddVendor.value
                              .vendorContactInfo!.emails![0]
                          : null,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.email);
                      },
                      validator: (value) {
                        return emailValidator(value, null);
                      },
                      onChanged: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.email);
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.facebookLink,
                      isRequired: false,
                      hintText: "https://www.facebook.com/username",
                      initialText: vendorController
                          .vendorOrBusinessDetail?.page?.facebookLink,
                      prefixSvg: AppAssets.fbIconWithoutCircle,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.facebookLink);
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.facebookLink);
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.twitterLink,
                      isRequired: false,
                      hintText: "https://www.twitter.com/username",
                      prefixSvg: AppAssets.twitterIcon,
                      initialText: vendorController
                          .vendorOrBusinessDetail?.page?.twitterLink,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.twitterLink);
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.twitterLink);
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.linkedInLink,
                      isRequired: false,
                      hintText: "https://www.linkedin.com/in/username",
                      prefixSvg: AppAssets.linkedIcon,
                      initialText: vendorController
                          .vendorOrBusinessDetail?.page?.linkedInLink,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.linkedInLink);
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.linkedInLink);
                      },
                      filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  CommonTextFieldNewWithLabel(
                      outerLabelText: AppTexts.youTubeLink,
                      isRequired: false,
                      hintText: "https://www.youtube.com/user/username",
                      prefixSvg: AppAssets.youtubeSvG,
                      initialText: vendorController
                          .vendorOrBusinessDetail?.page?.youtubeLink,
                      capitalization: TextCapitalization.none,
                      contentPadding: EdgeInsets.symmetric(
                          horizontal: 12.w, vertical: 12.h),
                      onSaved: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.youtubeLink);
                      },
                      validator: (value) {
                        return null;
                      },
                      onChanged: (value) {
                        vendorController.addUpVendorContactInfoToLocal(
                            value, VendorContactInfoEnums.youtubeLink);
                      },
                      filled: false),
                  // WidgetSpacer(
                  //   height: 16.h,
                  // ),
                  // CommonTextFieldNewWithLabel(
                  //     outerLabelText: AppTexts.email,
                  //     isRequired: false,
                  //     hintText: "e.g. johndoe@gmail.com",
                  //     initialText: (vendorController.localAddVendor.value.vendorContactInfo
                  //                 ?.emails?.isNotEmpty ??
                  //             false)
                  //         ? vendorController
                  //             .localAddVendor.value.vendorContactInfo!.emails![0]
                  //         : null,
                  //     capitalization: TextCapitalization.none,
                  //     contentPadding:
                  //         EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
                  //     onSaved: (value) {
                  //       vendorController.addUpVendorContactInfoToLocal(
                  //           value, VendorContactInfoEnums.email);
                  //     },
                  //     validator: (value) {
                  //       if (value != null && value.isNotEmpty) {
                  //         return emailValidator(value, null);
                  //       } else {
                  //         return null;
                  //       }
                  //     },
                  //     onChanged: (value) {
                  //       vendorController.addUpVendorContactInfoToLocal(
                  //           value, VendorContactInfoEnums.email);
                  //     },
                  //     filled: false),
                  WidgetSpacer(
                    height: 16.h,
                  ),
                  // PhoneFieldWidgets.phoneFieldLabel(labelText: AppTexts.phoneNumber),
                  // WidgetSpacer(
                  //   height: 8.h,
                  // ),
                  // IntlPhoneField(
                  //   disableLengthCheck: true,
                  //   initialValue: (vendorController.localAddVendor.value.vendorContactInfo
                  //               ?.phone?.isNotEmpty ??
                  //           false)
                  //       ? vendorController.localAddVendor.value.vendorContactInfo!.phone![0]
                  //       : null,
                  //   pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                  //   keyboardType: TextInputType.number,
                  //   inputFormatters: phoneInputFormatters(),
                  //   decoration: PhoneFieldWidgets.phoneFieldInputDecoration(
                  //       contentPadding:
                  //           EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h)),
                  //   validator: (value) {
                  //     if (value != null && value.number.isNotEmpty) {
                  //       return phoneValidator(value.completeNumber, null);
                  //     } else {
                  //       return null;
                  //     }
                  //   },
                  //   onChanged: (value) {
                  //     if (value.number.isNotEmpty) {
                  //       vendorController.addUpVendorContactInfoToLocal(
                  //           value.completeNumber, VendorContactInfoEnums.phone);
                  //     }
                  //   },
                  //   onSaved: (value) {
                  //     if (value?.number != null && value?.number.isNotEmpty == true) {
                  //       vendorController.addUpVendorContactInfoToLocal(
                  //           value?.completeNumber, VendorContactInfoEnums.phone);
                  //     }
                  //   },
                  // ),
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
                                if (vendorController
                                    .validateVendorContactInfoForm()) {
                                  if (showAppBar ?? false) {
                                    if (vendorController
                                        .vendorContactInfoFormKey.currentState!
                                        .validate()) {
                                      vendorController.vendorContactInfoFormKey
                                          .currentState!
                                          .save();
                                      vendorController.localAddVendor.value
                                              .selectedVendorId =
                                          vendorController
                                              .currentVendorId?.value;
                                      vendorController
                                          .updateVendorContactInfoRequest(
                                              vendorController
                                                  .localAddVendor.value);
                                    }
                                  }
                                }
                              },
                              isActive: true,
                              title: AppTexts.update),
                        ),
                      ],
                    ),
                  WidgetSpacer(
                    height: Platform.isIOS ? 32 : 16.h,
                  ),
                ],
              ),
            ),
          ),
      );
    });

}
}