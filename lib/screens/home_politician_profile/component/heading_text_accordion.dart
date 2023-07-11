import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class HeadingTextAccordion extends StatelessWidget {
  const HeadingTextAccordion({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            "Gun Regulation",
            style: AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp),
          ),
          Text(
            "No Information available ",
            style: AppTextStyle.bodySmallRegular
                .copyWith(fontSize: 14.sp, color: AppColors.generalSecondary),
          ),
        ],
      ),
    );
  }
}
