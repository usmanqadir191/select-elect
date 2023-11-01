import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/app_barr_action_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class JobTypeData extends StatelessWidget {
  final String name;
  final TextStyle? textStyle;
  final Function()? onTap, transferOnTap;
  final bool? selectIndex;
  final bool showIcon, showBorder;

  const JobTypeData({
    super.key,
    required this.name,
    required this.showIcon,
    this.onTap,
    required this.showBorder,
    this.textStyle,
    this.selectIndex,
    this.transferOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: transferOnTap ?? () {},
      child: Container(
        margin: EdgeInsets.only(bottom: 12.h),
        padding: showBorder
            ? EdgeInsets.symmetric(horizontal: 16.w, vertical: 14.h)
            : EdgeInsets.zero,
        decoration: BoxDecoration(
            border: Border.all(
                color: showBorder ? AppColors.generalTertiary : Colors.transparent,
                width: 1),
            borderRadius: BorderRadius.circular(8.r)),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      name,
                      style: textStyle ?? AppTextStyle.bodyNormalBold,
                    ),
                  ],
                ),
              ],
            ),
            if (showIcon)
              AppBarActionButton(onTap: onTap ?? () {}, svg: AppAssets.horizontalDots)
            else if (selectIndex == true)
              SvgPicture.asset(AppAssets.checkRadioFilled),
          ],
        ),
      ),
    );
  }
}
