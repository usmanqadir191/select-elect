import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class CommonFilterChip extends StatelessWidget {
  final String text;
  final Color bgColor;
  final Color textColor;
  const CommonFilterChip({
    Key? key,
    required this.text,
    required this.bgColor,
    required this.textColor,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          //width: 80.w,
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
          decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(50.r),
              border: Border.all(color: AppColors.generalTertiary)),
          child: Center(
              child: Text(
            text,
            style: AppTextStyle.captionMedium.copyWith(
              color: textColor,
            ),
          )),
        ),
      ],
    );
  }
}
