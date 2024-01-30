import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';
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
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SvgPicture.asset(AppAssets.info),
              WidgetSpacer(
                width: 10.w,
              ),
              SizedBox(
                width: 247.w,
                child: Text(
                  isParty == true
                      ? AppTexts.youAreInvitedToBecomeForAFollowingParty
                      : AppTexts.youAreInvitedToBecomeForAFollowingOrg,
                  style: AppTextStyle.bodyNormalBold
                      .copyWith(fontSize: 15.sp, color: AppColors.primary),
                ),
              ),
            ],
          ),
          // WidgetSpacer(
          //   width: 4.w,
          // ),
          TextButtonWidget(
            label: AppTexts.view,
            onTap: onTap,
            textStyle: AppTextStyle.bodyNormalBold.copyWith(color: AppColors.primary700),
          ),
        ],
      ),
    );
  }
}
