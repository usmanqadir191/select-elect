import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

import '../../../helpers/app_assets.dart';

class CommonVolunteerInfo extends StatelessWidget {
  final String heading, value;
  final bool isShowArrow;
  final Function()? onTap;
  const CommonVolunteerInfo(
      {super.key,
      required this.heading,
      required this.value,
      required this.isShowArrow,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: isShowArrow == true ? onTap : () {},
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    heading,
                    style: AppTextStyle.bodySmallRegular
                        .copyWith(color: AppColors.generalSecondary),
                  ),
                  Text(
                    value,
                    style: AppTextStyle.bodySmallRegular
                        .copyWith(color: AppColors.generalPrimary, fontSize: 16.sp),
                  ),
                ],
              ),
            ),
            if (isShowArrow == true) SvgPicture.asset(AppAssets.arrowForward),
          ],
        ),
      ),
    );
  }
}
