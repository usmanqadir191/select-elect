import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/svg.dart';

import '../../../helpers/app_assets.dart';
import '../../../helpers/app_text_style.dart';
import '../spacers/spacer.dart';

class CommonEventDetailTile extends StatelessWidget {
  final String svg, title;
  final bool? showArrow;
  final Function()? onTap;

  const CommonEventDetailTile(
      {super.key,
      required this.svg,
      required this.title,
      this.showArrow = false,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: showArrow == true ? onTap : () {},
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          mainAxisAlignment: showArrow == true
              ? MainAxisAlignment.spaceBetween
              : MainAxisAlignment.start,
          children: [
            Expanded(
              child: Row(
                children: [
                  SvgPicture.asset(
                    svg,
                    width: 16.h,
                    height: 16.h,
                  ),
                  WidgetSpacer(
                    width: 16.h,
                  ),
                  Expanded(
                    child: Text(
                      title,
                      style: AppTextStyle.bodyNormalRegular,
                    ),
                  ),
                ],
              ),
            ),
            if (showArrow == true)
              Padding(
                padding: EdgeInsets.symmetric(horizontal: 8.w),
                child: SvgPicture.asset(
                  AppAssets.arrowForward,
                  width: 16.h,
                  height: 16.h,
                  fit: BoxFit.scaleDown,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
