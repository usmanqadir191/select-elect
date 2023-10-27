import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';
import 'package:select_elect/utils/extra_function.dart';

class AddNewEmailField extends StatelessWidget {
  final TextEditingController controller;
  final int index;
  final String? initialText;

  const AddNewEmailField(
      {super.key,
      required this.controller,
      required this.index,
      this.initialText});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PartyController>(builder: (partyController) {
      return CommonTextFieldNewWithLabel(
          controller: controller,
          outerLabelText: "",
          showLabel: false,
          hintText: "e.g. johndoe@gmail.com",
          isRequired: false,
          suffixSvg: AppAssets.delete,
          capitalization: TextCapitalization.none,
          suffixOnTap: () {
            partyController.removeEmail(index);
            partyController.update();
          },
          contentPadding:
              EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
          onSaved: (value) {
            ///TODO of change email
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
