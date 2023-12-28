import "package:flutter/material.dart";
import "package:flutter_screenutil/flutter_screenutil.dart";
import "package:select_elect/helpers/app_colors.dart";
import "package:select_elect/helpers/app_text_style.dart";

class VolunteerTypes extends StatelessWidget {
  final String type;
  final Color? bgColor, textColor, borderColor;
  const VolunteerTypes({
    super.key,
    required this.type,
    this.bgColor,
    this.textColor,
    this.borderColor,
  });

  @override
  Widget build(BuildContext context) {
    return FittedBox(
      child: Container(
        margin: EdgeInsets.only(right: 8.w, bottom: 8.h),
        padding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 4.h),
        decoration: BoxDecoration(
            color: bgColor ?? AppColors.white,
            border: Border.all(
              color: borderColor ?? AppColors.generalTertiary,
            ),
            borderRadius: BorderRadius.circular(100.r)),
        child: Center(
          child: Text(
            type,
            style: AppTextStyle.bodyNormalMedium.copyWith(
              color: textColor ?? AppColors.generalPrimary,
            ),
            maxLines: 2,
          ),
        ),
      ),
    );
  }
}
