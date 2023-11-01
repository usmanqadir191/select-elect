import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class JobFilter extends StatelessWidget {
  final String text;
  final Function() onTap;
  const JobFilter({super.key, required this.text, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(color: AppColors.generalTertiary, width: 1),
            borderRadius: BorderRadius.circular(400.r)),
        padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
        child: Row(
          children: [
            Text(
              text,
              style: AppTextStyle.captionMedium,
            ),
            SvgPicture.asset(
              AppAssets.caretDown,
              width: 14.w,
              height: 14.w,
            )
          ],
        ),
      ),
    );
  }
}
