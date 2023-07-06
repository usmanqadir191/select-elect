import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:select_elect/helpers/app_colors.dart";
import "package:select_elect/helpers/app_text_style.dart";

class VolunteerTypes extends StatelessWidget {
  final String type;
  final Color? bgColor;
  const VolunteerTypes({
    super.key,
    required this.type,
    this.bgColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          color: bgColor ?? AppColors.white,
          border: Border.all(
            color: AppColors.generalTertiary,
          ),
          borderRadius: BorderRadius.circular(100.r)),
      child: Center(
        child: Text(
          type,
          style: AppTextStyle.bodySmallMedium.copyWith(color: AppColors.generalPrimary),
        ),
      ),
    );
  }
}
