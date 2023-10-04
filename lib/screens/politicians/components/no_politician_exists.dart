import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class NoPoliticianExist extends StatelessWidget {
  final String title;
  final String subTitle;
  final double? titleSize;
  const NoPoliticianExist({
    Key? key,
    required this.title,
    required this.subTitle,
    this.titleSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          title,
          style: AppTextStyle.headingsH5
              .copyWith(fontSize: titleSize ?? 24.sp, height: 1.6),
          textAlign: TextAlign.center,
        ),
        Text(
          subTitle,
          style: AppTextStyle.bodySmallRegular
              .copyWith(fontSize: 14.sp, color: AppColors.generalSecondary),
          textAlign: TextAlign.center,
        )
      ],
    );
  }
}
