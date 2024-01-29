import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class MemberRequestWarning extends StatelessWidget {
  final Function()? onTap;
  final bool? isParty;
  const MemberRequestWarning({super.key, this.onTap, this.isParty});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.primary100,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(AppAssets.info),
              WidgetSpacer(
                width: 12.w,
              ),
              SizedBox(
                width: 250.w,
                child: Text(
                  isParty == true
                      ? AppTexts.youAreInvitedToBecomeForAFollowingParty
                      : AppTexts.youAreInvitedToBecomeForAFollowingOrg,
                  style: AppTextStyle.bodyNormalBold
                      .copyWith(fontSize: 16.sp, color: AppColors.primary),
                ),
              ),
            ],
          ),
          WidgetSpacer(
            width: 16.w,
          ),
          GestureDetector(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 8.w),
              child: Text(
                AppTexts.view,
                style: AppTextStyle.bodyNormalBold.copyWith(color: AppColors.primary700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
