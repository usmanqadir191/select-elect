import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonOrderDetailTile extends StatelessWidget {
  final String heading, text;
  final bool? showDivider;
  final bool? showArrow;
  final Function()? onTap;
  const CommonOrderDetailTile(
      {super.key,
      required this.heading,
      required this.text,
      this.showDivider = true,
      this.showArrow = false,
      this.onTap});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        if (showArrow == false)
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                heading,
                style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
              ),
              Text(
                text,
                style: AppTextStyle.bodyNormalRegular,
              ),
            ],
          )
        else
          GestureDetector(
            onTap: onTap,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      heading,
                      style:
                          AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
                    ),
                    Text(
                      text,
                      style: AppTextStyle.bodyNormalRegular,
                    ),
                  ],
                ),
                SvgPicture.asset(AppAssets.arrowForward),
              ],
            ),
          ),
        WidgetSpacer(
          height: 12.h,
        ),
        if (showDivider == true) const CommonDivider(),
        if (showDivider == true)
          WidgetSpacer(
            height: 12.h,
          ),
      ],
    );
  }
}
