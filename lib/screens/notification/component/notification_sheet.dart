import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class NotificationSheetTile extends StatelessWidget {
  final String iconUrl, heading;
  final Function()? onTap;

  const NotificationSheetTile(
      {super.key, required this.iconUrl, required this.heading, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h),
          child: Row(
            children: [
              SvgPicture.asset(
                iconUrl,
                color: AppColors.generalPrimary,
                height: 24.h,
                width: 24.h,
                fit: BoxFit.scaleDown,
              ),
              WidgetSpacer(
                width: 16.w,
              ),
              Text(
                heading,
                style: AppTextStyle.bodyNormalRegular,
              )
            ],
          ),
        ),
      ),
    );
  }
}
