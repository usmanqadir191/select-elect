import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PoliticalExperienceAccordion extends StatelessWidget {
  final Widget? badge;

  const PoliticalExperienceAccordion({super.key, this.badge});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.symmetric(vertical: 6.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(kBorderRadius8),
          border: Border.all(color: AppColors.generalTertiary)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "DEMOCRATS",
                style: AppTextStyle.captionBold.copyWith(
                    color: AppColors.generalSecondary, fontSize: 12.sp),
              ),
              WidgetSpacer(
                height: 4.h,
              ),
              Text(
                "President of the United States",
                style: AppTextStyle.bodyNormalBold
                    .copyWith(fontSize: 16.sp, height: 1.5),
              ),
              WidgetSpacer(
                height: 2.h,
              ),
              Text(
                "Alabama · General Elections 2024",
                style: AppTextStyle.captionRegular.copyWith(
                    fontSize: 12.sp, color: AppColors.generalSecondary),
              )
            ],
          ),
          if (badge != null) badge!
        ],
      ),
    );
  }
}
