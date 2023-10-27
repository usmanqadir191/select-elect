import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddNewPhoneNumber extends StatelessWidget {
  final TextEditingController controller;
  String? countryCode;
  final int index;
  final String? initialValue;

  AddNewPhoneNumber(
      {super.key,
      required this.index,
      this.countryCode,
      this.initialValue,
      required this.controller});

  @override
  Widget build(BuildContext context) {
    if (controller.text.isNotEmpty) {
      countryCode = controller.text.isNotEmpty
          ? Get.find<AppConfigController>()
              .getCountryCodeFromDialCode(controller.text.split("-").first)
          : Get.find<AppConfigController>().getCountryCodeFromDialCode("+1");
      controller.text =
          controller.text.isNotEmpty ? controller.text.split("-").last : "";
      log("country code: ${countryCode}");
      log("country code: ${controller.text}");
    }

    return GetBuilder<PartyController>(builder: (partyController) {
      return IntlPhoneField(
          controller: controller,
          initialCountryCode: countryCode,
          disableLengthCheck: true,
          pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
          keyboardType: TextInputType.number,
          inputFormatters: phoneInputFormatters(),
          decoration: PhoneFieldWidgets.phoneFieldInputDecoration(
              contentPadding:
                  EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
              suffixSvg: AppAssets.delete,
              suffixOnTap: () {
                log("index: ${index}");
                log("length: ${partyController.phoneList.length}");
                partyController.removePhone(index);
              }),
          validator: (value) {
            return phoneValidator(value?.completeNumber, null);
          },
          onChanged: (value) {
            ///TODO of phone number on changed
          },
          onSaved: (value) {
            print(value);
            if (partyController.phoneList[index].text
                .contains(value!.countryCode)) {
            } else {
              partyController.phoneList[index].text =
                  "${value.countryCode}-${value.number}";
            }
          });
    });
  }
}
