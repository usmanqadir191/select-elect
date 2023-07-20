import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class NoPoliticianExist extends StatelessWidget {
  final String? imagePath;
  final String? title;
  final String? subTitle;
  final Function()? onPressed;
  final bool? isVerified;

  const NoPoliticianExist(
      {Key? key,
      this.imagePath,
      this.title,
      this.subTitle,
      this.onPressed,
      this.isVerified})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text(
          AppTexts.noPoliticianFound,
          style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp, height: 1.6),
          textAlign: TextAlign.center,
        ),
        Text(
          AppTexts.addPolitician,
          style: AppTextStyle.bodySmallRegular
              .copyWith(fontSize: 14.sp, color: AppColors.generalSecondary),
          textAlign: TextAlign.center,
        )
      ],
    );
  }
}
