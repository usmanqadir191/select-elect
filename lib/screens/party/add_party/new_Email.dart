import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddNewEmailField extends StatelessWidget {
  final Function(AddNewEmailField) removeCard;
  final int index;

  const AddNewEmailField(
      {super.key, required this.removeCard, required this.index});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return CommonTextFieldNewWithLabel(
          outerLabelText: "",
          showLabel: false,
          isRequired: false,
          suffixSvg: AppAssets.delete,
          capitalization: TextCapitalization.none,
          suffixOnTap: () {
            partyController.removeEmail(this);
          },
          contentPadding:
              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          onSaved: (value) {
            if (kDebugMode) {
              print(
                  "added phones list => ${partyController.localAddParty.value.partyContactInfo?.emails}");
              print("current phone number value => $value");
            }
            if (value != null &&
                !(partyController.localAddParty.value.partyContactInfo?.emails
                        ?.contains(value) ??
                    false)) {
              partyController.localAddParty.value.partyContactInfo?.emails ??=
                  [];
              partyController.localAddParty.value.partyContactInfo?.emails
                  ?.add(value);
              partyController.update();
            }
          },
          validator: (value) {
            if (value?.isNotEmpty ?? true) {
              return emailValidator(value, null);
            }
            return null;
          },
          onChanged: (value) {
            ///TODO of politician prefix on changed
          },
          filled: false);
    });
  }
}
