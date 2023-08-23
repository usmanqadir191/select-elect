import 'package:flutter/material.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';

class EditProfileHeader extends StatelessWidget {
  final String header;
  final Function() onTap;
  const EditProfileHeader({super.key, required this.header, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          header,
          style: AppTextStyle.headingH6,
        ),
        TextButtonWidget(
          label: AppTexts.edit,
          textStyle:
              AppTextStyle.bodyNormalBold.copyWith(color: AppColors.partyRepublican),
          onTap: onTap,
        )
      ],
    );
  }
}
