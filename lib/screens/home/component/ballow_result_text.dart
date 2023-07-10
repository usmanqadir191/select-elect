import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';

import 'package:select_elect/helpers/app_text_style.dart';

class BallotResultText extends StatelessWidget {
  final String text;
  const BallotResultText({
    super.key,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Text(
        text,
        style: AppTextStyle.bodySmallMedium
            .copyWith(color: AppColors.generalSecondary, fontSize: 14.sp),
        maxLines: 1,
      ),
    );
  }
}
