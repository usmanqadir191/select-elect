import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class ApplicantsData extends StatelessWidget {
  final String heading, value;
  const ApplicantsData({super.key, required this.heading, required this.value});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(8.r),
          border: Border.all(color: AppColors.generalTertiary)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style:
                AppTextStyle.bodyNormalMedium.copyWith(color: AppColors.generalPrimary),
          ),
          Text(
            value,
            style:
                AppTextStyle.captionRegular.copyWith(color: AppColors.generalSecondary),
          ),
        ],
      ),
    );
  }
}
