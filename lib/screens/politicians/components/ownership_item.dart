import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

import '../../../helpers/app_text_style.dart';

class OwnerShipItem extends StatelessWidget {
  final String svg, heading;
  final String? secLine;
  final Function()? onTap;
  const OwnerShipItem(
      {super.key, required this.svg, required this.heading, this.secLine, this.onTap});

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.white,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                svg,
                // color: AppColors.generalPrimary,
                height: 22.h,
                width: 22.h,
              ),
              WidgetSpacer(
                width: 16.w,
              ),
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    heading,
                    style: AppTextStyle.bodySmallRegular,
                  ),
                  if (secLine != null)
                    Text(
                      secLine!,
                      style: AppTextStyle.bodySmallRegular
                          .copyWith(color: AppColors.generalSecondary),
                    ),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
