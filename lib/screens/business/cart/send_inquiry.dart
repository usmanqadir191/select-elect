import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/cart_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class SendInquiry extends StatelessWidget {
  SendInquiry({super.key});

  final GlobalKey<FormState> formkey = GlobalKey();

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CartController>(builder: (cartController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: customAppBar(title: AppTexts.sendInquiry, centerTitle: false),
        body: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Form(
            key: formkey,
            child: Column(
              children: [
                CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.name,
                  hintText: "John doe",
                  isRequired: true,
                  autoFocused: false,
                  // readOnly: true,
                  enabled:
                      Get.find<UserController>().userModel.value.firstName == null ? true : false,
                  readOnly:
                      Get.find<UserController>().userModel.value.firstName == null ? false : true,
                  initialText:
                      "${Get.find<UserController>().userModel.value.firstName} ${Get.find<UserController>().userModel.value.lastName} ",
                  textInputAction: TextInputAction.next,
                  capitalization: TextCapitalization.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  onSaved: (value) {},
                  validator: (value) {
                    return null;
                  },

                  onChanged: (value) {},

                  filled:
                      Get.find<UserController>().userModel.value.firstName == null ? false : true,
                  fillColor: AppColors.generalDisabled,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.email,
                  hintText: "",
                  isRequired: true,
                  autoFocused: false,
                  enabled: Get.find<UserController>().userModel.value.email == null ? true : false,
                  readOnly: Get.find<UserController>().userModel.value.email == null ? false : true,
                  initialText: Get.find<UserController>().userModel.value.email,
                  textInputAction: TextInputAction.next,
                  capitalization: TextCapitalization.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  onSaved: (value) {
                    if (Get.find<UserController>().userModel.value.email != null) {
                      cartController.localCreateOrder.value.email =
                          Get.find<UserController>().userModel.value.email;
                      cartController.update();
                    } else {
                      cartController.localCreateOrder.value.email = value ?? "";
                      cartController.update();
                    }
                  },
                  validator: (value) {
                    return emailValidator(value, null);
                  },
                  onChanged: (value) {
                    if (Get.find<UserController>().userModel.value.email != null) {
                      cartController.localCreateOrder.value.email =
                          Get.find<UserController>().userModel.value.email;
                    } else {
                      cartController.localCreateOrder.value.email = value ?? "";
                    }
                    cartController.update();
                  },
                  filled: Get.find<UserController>().userModel.value.email == null ? false : true,
                  fillColor: AppColors.generalDisabled,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                PhoneFieldWidgets.phoneFieldLabel(
                    labelText: AppTexts.phoneNumber, isRequired: true),
                WidgetSpacer(
                  height: 6.h,
                ),
                IntlPhoneField(
                  disableLengthCheck: true,
                  decoration: PhoneFieldWidgets.phoneFieldInputDecoration(
                    filled: Get.find<UserController>().userModel.value.phoneNumber == null
                        ? false
                        : true,
                    fillColor: AppColors.generalDisabled,
                  ),
                  readOnly:
                      Get.find<UserController>().userModel.value.phoneNumber == null ? false : true,
                  enabled:
                      Get.find<UserController>().userModel.value.phoneNumber == null ? true : false,
                  initialValue: Get.find<UserController>().userModel.value.phoneNumber,
                  autofocus: false,
                  textInputAction: TextInputAction.done,
                  pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
                  inputFormatters: phoneInputFormatters(),
                  dropdownDecoration: PhoneFieldWidgets.phoneFieldBoxDecoration(),
                  validator: (value) {
                    return phoneValidator(value?.completeNumber, null);
                  },
                  onChanged: (value) {
                    if (Get.find<UserController>().userModel.value.phoneNumber != null) {
                      cartController.localCreateOrder.value.phoneNumber =
                          Get.find<UserController>().userModel.value.phoneNumber;
                    } else {
                      cartController.localCreateOrder.value.phoneNumber =
                          "${value.countryCode}-${value.number}";
                    }
                  },
                  onSaved: (value) {
                    if (Get.find<UserController>().userModel.value.phoneNumber != null) {
                      cartController.localCreateOrder.value.phoneNumber =
                          Get.find<UserController>().userModel.value.phoneNumber;
                    } else {
                      cartController.localCreateOrder.value.phoneNumber =
                          "${value?.countryCode}-${value?.number}";
                    }
                  },
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                CommonTextFieldNewWithLabel(
                  outerLabelText: AppTexts.note,
                  hintText: AppTexts.anyThingYourLikeToSay,
                  autoFocused: false,
                  textInputAction: TextInputAction.next,
                  capitalization: TextCapitalization.none,
                  contentPadding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                  onSaved: (value) {
                    cartController.localCreateOrder.value.note = value;
                  },
                  maxLines: 6,
                  minLines: 5,
                  validator: (value) {
                    return null;
                  },
                  onChanged: (value) {
                    cartController.localCreateOrder.value.note = value;
                  },
                  filled: false,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                MainButton(
                  title: AppTexts.submit,
                  isActive: true,
                  width: Get.width,
                  onTap: () {
                    closeKeyBoard(context);
                    if (formkey.currentState!.validate()) {
                      formkey.currentState!.save();

                      if (cartController.localCreateOrder.value.phoneNumber!.isNotEmpty) {
                        cartController.createNewOrderApi();
                      } else {
                        Util.showErrorSnackBar(AppTexts.phoneNumberIsRequired);
                      }
                    }
                  },
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
