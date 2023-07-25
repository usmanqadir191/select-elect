import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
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
  final bool? showBorder;
  final EdgeInsets? padding;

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
            color:
                isBgRequired == true ? AppColors.generalBG : Colors.transparent,
            padding: padding ??
                EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            alignment: Alignment.center,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Text(
                    heading,
                    style: AppTextStyle.bodyNormalMedium
                        .copyWith(fontSize: 16.sp, height: 1.5),
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SvgPicture.asset(
                  svgImg,
                ),
              ],
            ),
          ),
        ),
        expandData,
        if (showBorder == true) const CommonDivider(),
      ],
    );
  }
}
