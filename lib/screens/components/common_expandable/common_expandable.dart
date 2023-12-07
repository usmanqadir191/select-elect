import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonExpandable extends StatelessWidget {
  final Function()? onExpand;
  final int? index;
  final String heading, svgImg;
  final Widget expandData;
  final bool? isBgRequired;
  final bool? showBorder, showDragIcon;
  final EdgeInsets? padding;
  final TextStyle? headingStyle;

  const CommonExpandable({
    super.key,
    required this.onExpand,
    this.index,
    this.isBgRequired = true,
    required this.heading,
    required this.svgImg,
    required this.expandData,
    this.showBorder = true,
    this.padding,
    this.showDragIcon,
    this.headingStyle,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: onExpand,
          child: Container(
            color: isBgRequired == true ? AppColors.generalBG : Colors.transparent,
            padding: padding ?? EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Row(
                    children: [
                      if (showDragIcon == true)
                        SvgPicture.asset(
                          AppAssets.dragIndicator,
                          color: AppColors.generalPrimary,
                        ),
                      if (showDragIcon == true)
                        WidgetSpacer(
                          width: 12.w,
                        ),
                      Text(
                        heading,
                        style: headingStyle ??
                            AppTextStyle.bodyNormalMedium
                                .copyWith(fontSize: 16.sp, height: 1.5),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ],
                  ),
                ),
                SvgPicture.asset(
                  svgImg,
                ),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.only(left: showDragIcon == true ? 32.w : 0.w),
          child: expandData,
        ),
        if (showBorder == true)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.5.w),
            child: const CommonDivider(),
          ),
      ],
    );
  }
}
