import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:intl_phone_field/intl_phone_field.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/model/local/add_party/party_contact_info_model.dart';
import 'package:select_elect/screens/components/text_field/phone_field_widgets.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddNewPhoneNumber extends StatelessWidget {
  final Function(AddNewPhoneNumber) removeCard;
  final int index;
  final String? initialValue;

  const AddNewPhoneNumber(
      {super.key,
      required this.removeCard,
      required this.index,
      this.initialValue});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return IntlPhoneField(
        initialValue: initialValue,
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
          partyController.localAddParty.value.partyContactInfo ??=
              PartyContactInfoModel();
          partyController.localAddParty.value.partyContactInfo?.phone ??= [];
          if (value != null &&
              !(partyController.localAddParty.value.partyContactInfo?.phone
                      ?.contains(value.completeNumber) ??
                  false) &&
              value.number.isNotEmpty) {
            partyController.localAddParty.value.partyContactInfo?.phone
                ?.add(value.completeNumber);
            partyController.update();
          }
        },
      );
    });
  }
}
