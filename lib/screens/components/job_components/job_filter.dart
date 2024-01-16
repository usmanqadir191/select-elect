import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class JobFilter extends StatelessWidget {
  final String text;
  final bool? showIcon;
  final Function() onTap;

  const JobFilter({
    super.key,
    this.showIcon = true,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            color: AppColors.white,
            border: Border.all(color: AppColors.generalTertiary, width: 1),
            borderRadius: BorderRadius.circular(400.r)),
        padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: AppTextStyle.captionMedium.copyWith(color: AppColors.generalPrimary),
            ),
            if (showIcon == true)
              WidgetSpacer(
                width: 6.w,
              ),
            if (showIcon == true)
              SvgPicture.asset(
                AppAssets.caretDown,
                width: 14.w,
                height: 14.w,
                color: AppColors.generalPrimary,
              )
          ],
        ),
      ),
    );
  }
}

class JobFilterFilled extends StatelessWidget {
  final String text;
  final bool? isShowIcon;
  final Function() onTap;
  final Color? bgColor;

  const JobFilterFilled({
    super.key,
    this.isShowIcon = true,
    this.bgColor,
    required this.text,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            color: bgColor ?? AppColors.primary, borderRadius: BorderRadius.circular(400.r)),
        padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Text(
              text,
              style: AppTextStyle.captionMedium.copyWith(color: AppColors.white),
            ),
            if (isShowIcon == true)
              WidgetSpacer(
                width: 6.w,
              ),
            if (isShowIcon == true)
              SvgPicture.asset(AppAssets.cross, width: 14.w, height: 14.w, color: AppColors.white)
          ],
        ),
      ),
    );
  }
}
