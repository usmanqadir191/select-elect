import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class EducationAccordion extends StatelessWidget {
  const EducationAccordion({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "1989",
          style: AppTextStyle.captionRegular
              .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
        ),
        WidgetSpacer(
          height: 4.h,
        ),
        Text(
          "College of Law - Syracuse University",
          style: AppTextStyle.bodySmallMedium.copyWith(
            fontSize: 14.sp,
          ),
        ),
      ],
    );
  }
}
