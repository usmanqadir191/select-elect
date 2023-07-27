import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class EndorsementTile extends StatelessWidget {
  const EndorsementTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipOval(
          child: Image.asset(
            AppAssets.candidate,
            width: 40.h,
            height: 40.h,
            fit: BoxFit.cover,
          ),
        ),
        WidgetSpacer(
          width: 8.w,
        ),
        Expanded(
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
            decoration: BoxDecoration(
                color: AppColors.generalBGG,
                borderRadius: BorderRadius.circular(kBorderRadius8)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Text(
                      "Cory Skinner",
                      style: AppTextStyle.bodySmallBold.copyWith(
                        fontSize: 14.sp,
                      ),
                    ),
                    WidgetSpacer(
                      width: 4.w,
                    ),
                    Text(
                      "·",
                      style: AppTextStyle.bodySmallBold,
                    ),
                    WidgetSpacer(
                      width: 4.w,
                    ),
                    Text(
                      "23 Jun at 3:05 PM",
                      style: AppTextStyle.bodyNormalRegular.copyWith(
                        color: AppColors.generalPrimary,
                        fontSize: 12.sp,
                      ),
                    ),
                  ],
                ),
                SizedBox(
                  width: 294.w,
                  child: Text(
                    "Joseph R. Biden is a good politician and he really helped us in many ways",
                    style: AppTextStyle.bodyNormalRegular.copyWith(
                      fontSize: 16.sp,
                    ),
                  ),
                ),
              ],
            ),
          ),
        )
      ],
    );
  }
}
