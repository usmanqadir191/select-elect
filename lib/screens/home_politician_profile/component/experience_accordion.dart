import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ExperienceAccordion extends StatelessWidget {
  const ExperienceAccordion({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          "State · Dates",
          style: AppTextStyle.captionRegular
              .copyWith(color: AppColors.generalSecondary, fontSize: 12.sp),
        ),
        WidgetSpacer(
          height: 4.h,
        ),
        Text(
          "Job Title - Company Name",
          style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
        ),
        WidgetSpacer(
          height: 2.h,
        ),
        Text(
          "Role Description",
          style: AppTextStyle.bodySmallRegular.copyWith(fontSize: 14.sp),
        )
      ],
    );
  }
}
