import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PopUpMenuItemRow extends StatelessWidget {
  final String svg, title;
  final double? width;
  const PopUpMenuItemRow({super.key, required this.svg, required this.title, this.width});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        SvgPicture.asset(
          svg,
          color: AppColors.generalPrimary,
          height: 24.h,
          width: 24.w,
        ),
        WidgetSpacer(
          width: 16.w,
        ),
        SizedBox(
          width: width ?? 120.w,
          child: Text(
            title,
            style: AppTextStyle.bodyNormalRegular
                .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
          ),
        ),
      ],
    );
  }
}
