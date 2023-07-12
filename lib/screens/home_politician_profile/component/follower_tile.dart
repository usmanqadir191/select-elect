import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class FollowerTile extends StatelessWidget {
  const FollowerTile({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 16.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Row(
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
                  width: 16.w,
                ),
                Expanded(
                  child: Text(
                    " Cory Skinner ",
                    maxLines: 1,
                    style: AppTextStyle.bodySmallRegular.copyWith(fontSize: 14.sp),
                  ),
                ),
              ],
            ),
          ),
          MainButton(
            title: AppTexts.follow,
            isActive: true,
            padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
            textColor: AppColors.background,
            onTap: () {},
          )
        ],
      ),
    );
  }
}
