import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class VolunteerExperienceAccordion extends StatelessWidget {
  const VolunteerExperienceAccordion({super.key});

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
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "MARK KELLY",
                  style: AppTextStyle.captionBold.copyWith(
                      fontSize: 12.sp, color: AppColors.partyRepublican),
                ),
                WidgetSpacer(
                  height: 4.h,
                ),
                Text(
                  "Voulteer Title",
                  style:
                      AppTextStyle.bodyNormalMedium.copyWith(fontSize: 16.sp),
                ),
                WidgetSpacer(
                  height: 4.h,
                ),
                Text(
                  "Alabama · 2018 – 2020",
                  style: AppTextStyle.captionRegular.copyWith(
                      fontSize: 12.sp, color: AppColors.generalSecondary),
                ),
                Text(
                  "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Phasellus rhoncus fringilla elit, ut lobortis mauris luctus eget. Fusce id scelerisque orci, eget fermentum felis",
                  style: AppTextStyle.bodySmallRegular
                      .copyWith(fontSize: 14.sp, height: 1.45),
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
