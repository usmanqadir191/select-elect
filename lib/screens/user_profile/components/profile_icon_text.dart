import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ProfileIconText extends StatelessWidget {
  final String svg, heading;
  final Function() onTap;

  const ProfileIconText({
    super.key,
    required this.svg,
    required this.heading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      child: InkWell(
        onTap: onTap,
        child: Container(
          width: 171.w,
          padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 16.h),
          decoration: BoxDecoration(
              color: AppColors.background,
              borderRadius: BorderRadius.circular(kBorderRadius8),
              boxShadow: const [
                BoxShadow(
                    offset: Offset(0.0, 3.0),
                    blurRadius: 3,
                    spreadRadius: 0.05,
                    color: AppColors.generalDisabled,
                    blurStyle: BlurStyle.normal)
              ],
              border: Border.all(color: AppColors.generalTertiary)),
          child: Column(
            children: [
              SvgPicture.asset(svg),
              WidgetSpacer(
                height: 16.h,
              ),
              Text(
                heading,
                style: AppTextStyle.bodyNormalBold.copyWith(fontSize: 16.sp),
                maxLines: 1,
              )
            ],
          ),
        ),
      ),
    );
  }
}
