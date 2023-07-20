import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class PositionElectedBadge extends StatelessWidget {
  const PositionElectedBadge({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
      alignment: Alignment.center,
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(kBorderRadius400),
          color: AppColors.statesSuccess500),
      child: Text(
        AppTexts.elected,
        style: AppTextStyle.captionMedium
            .copyWith(fontSize: 12.sp, color: AppColors.white),
      ),
    );
  }
}
