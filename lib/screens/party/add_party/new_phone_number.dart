import 'dart:developer';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddNewPhoneNumber extends StatelessWidget {
  final Function(AddNewPhoneNumber) removeCard;
  final int index;

  const AddNewPhoneNumber(
      {super.key, required this.removeCard, required this.index});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return IntlPhoneField(
        disableLengthCheck: true,
        pickerDialogStyle: PhoneFieldWidgets.phoneFieldPickerDialogStyle(),
        keyboardType: TextInputType.number,
        inputFormatters: phoneInputFormatters(),
        decoration: PhoneFieldWidgets.phoneFieldInputDecoration(
            contentPadding:
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            suffixSvg: AppAssets.delete,
            suffixOnTap: () {
              partyController.removePhone(this);
            }),
        validator: (value) {
          return phoneValidator(value?.completeNumber, null);
        },
        onChanged: (value) {
          ///TODO of phone number on changed
        },
        onSaved: (value) {
          if (kDebugMode) {
            print(
                "added phones list => ${partyController.localAddParty.value.partyContactInfo?.phone}");
            print("current phone number value => ${value?.completeNumber}");
          }
          if (value != null &&
              !(partyController.localAddParty.value.partyContactInfo?.phone
                      ?.contains(value.completeNumber) ??
                  false)) {
            log("in add phone number to list");
            partyController.localAddParty.value.partyContactInfo?.phone ??= [];
            partyController.localAddParty.value.partyContactInfo?.phone
                ?.add(value.completeNumber);
            partyController.update();
          }
        },
      );
    });
  }
}
