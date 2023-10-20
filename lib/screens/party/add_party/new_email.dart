import 'dart:developer';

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
  final String? initialText;

  const AddNewEmailField(
      {super.key,
      required this.removeCard,
      required this.index,
      this.initialText});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return CommonTextFieldNewWithLabel(
          outerLabelText: "",
          showLabel: false,
          hintText: "e.g. johndoe@gmail.com",
          initialText: initialText,
          isRequired: false,
          suffixSvg: AppAssets.delete,
          capitalization: TextCapitalization.none,
          suffixOnTap: () {
            // log("indexONTAP => $index");
            // partyController.removeEmail(this);
            removeCard(this);
          },
          contentPadding:
              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          onSaved: (value) {
            partyController.localAddParty.value.partyContactInfo?.emails ??= [];
            if (value != null &&
                !(partyController.localAddParty.value.partyContactInfo?.emails
                        ?.contains(value) ??
                    false)) {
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
