import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class WarningMessage extends StatelessWidget {
  final String? heading, message, svg;
  final Color? bgColor, headTextColor;

  final Function()? closeOnTap;

  const WarningMessage({
    super.key,
    this.closeOnTap,
    this.heading,
    this.message,
    this.bgColor,
    this.svg,
    this.headTextColor,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
          color: bgColor ?? AppColors.primary100,
          borderRadius: BorderRadius.circular(8.r)),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          Expanded(
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SvgPicture.asset(svg ?? AppAssets.info),
                WidgetSpacer(
                  width: 12.w,
                ),
                Expanded(
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              heading ?? "",
                              style: AppTextStyle.bodyNormalBold.copyWith(
                                  fontSize: 16.sp,
                                  color: headTextColor ?? AppColors.primary),
                            ),
                            WidgetSpacer(
                              height: 1.h,
                            ),
                            Text(
                              message ?? "",
                              style: AppTextStyle.bodyNormalRegular,
                              overflow: TextOverflow.visible,
                            )
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          AppBarActionButton(
              backgroundColor: AppColors.primary100,
              onTap: closeOnTap ?? () {},
              svg: AppAssets.cross)
        ],
      ),
    );
  }
}
