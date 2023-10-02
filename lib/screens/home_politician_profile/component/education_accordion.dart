import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class EducationAccordion extends StatelessWidget {
  final String? text;

  const EducationAccordion({super.key, this.text});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          text ?? "",
          style: AppTextStyle.bodyNormalRegular.copyWith(
            fontSize: 16.sp,
          ),
        ),
      ],
    );
  }
}
