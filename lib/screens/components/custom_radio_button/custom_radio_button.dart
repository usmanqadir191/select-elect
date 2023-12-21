import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class CustomRadioButton extends StatelessWidget {
  final bool? isActive;
  final String? label;
  final bool? isWhite;

  const CustomRadioButton({Key? key, this.isActive, this.label, this.isWhite = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: 24.h,
          width: 24.h,
          decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: isActive == true
                  ? AppColors.white
                  : isWhite!
                      ? AppColors.white
                      : AppColors.generalTertiary,
              border: Border.all(
                  color: isActive == true ? AppColors.primary : AppColors.generalTertiary,
                  width: 7.h)),
        ),
        if (label != null)
          Text(
            label!,
            style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
          ),
      ],
    );
  }
}
