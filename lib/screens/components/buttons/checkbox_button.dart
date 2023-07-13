import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CommonCheckboxButton extends StatelessWidget {
  final String svg;
  final Function() onTap;
  final bool? showBorder;
  final double? splashRadius;
  final Color? fillColor;
  final Color? iconColor;
  final double? borderRadius;
  final double? height;
  final double? width;
  final double? iconHeight;
  final double? iconWidth;
  final BoxShape? boxShape;
  final bool? isCenterAligned;

  const CommonCheckboxButton(
      {super.key,
      required this.svg,
      required this.onTap,
      this.showBorder = true,
      this.splashRadius,
      this.iconColor,
      this.fillColor,
      this.borderRadius,
      this.boxShape,
      this.height,
      this.width,
      this.isCenterAligned,
      this.iconHeight,
      this.iconWidth});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
          height: height ?? 24.h,
          width: width ?? 24.w,
          padding: EdgeInsets.symmetric(horizontal: 5.w, vertical: 7.h),
          decoration: BoxDecoration(
              color: fillColor,
              border: showBorder!
                  ? Border.all(color: AppColors.generalTertiary, width: 1.5)
                  : null,
              shape: boxShape ?? BoxShape.rectangle,
              borderRadius: boxShape == BoxShape.circle
                  ? null
                  : BorderRadius.circular(borderRadius ?? kBorderRadius8)),
          child: SvgPicture.asset(
            svg,
            height: iconHeight ?? 10.h,
            width: iconWidth ?? 14.w,
            fit: BoxFit.scaleDown,
            color: iconColor,
          )),
    );
  }
}
