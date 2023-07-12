import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';

class CommonExpandable extends StatelessWidget {
  final Function()? onExpand;
  final int? index;
  final String heading, svgImg;
  final Widget expandData;
  final bool? isBgRequired;
  final bool? showBorder;
  const CommonExpandable({
    super.key,
    required this.onExpand,
    this.index,
    this.isBgRequired = true,
    required this.heading,
    required this.svgImg,
    required this.expandData,
    this.showBorder = true,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // if (index != 0) const CommonDivider(),
        GestureDetector(
          onTap: onExpand,
          child: Container(
            color: isBgRequired == true ? AppColors.generalBG : Colors.transparent,
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Expanded(
                  child: Text(
                    heading,
                    style: isBgRequired == true
                        ? AppTextStyle.bodyNormalBold.copyWith(fontSize: 16.sp)
                        : AppTextStyle.bodySmallMedium.copyWith(fontSize: 16.sp),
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
        if (showBorder == true) const CommonDivider(),
        expandData
      ],
    );
  }
}
