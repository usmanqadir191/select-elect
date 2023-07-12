import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CommonIconButton extends StatelessWidget {
  final String svg;
  final Function() onTap;
  final bool? showBorder;
  final double? splashRadius;
  final Color? fillColor;
  final Color? iconColor;
  final double? borderRadius;
  final double? height;
  final double? width;
  final double? iconSize;
  final BoxShape? boxShape;
  final bool? isCenterAligned;

  const CommonIconButton(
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
      this.iconSize,
      this.isCenterAligned});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        height: height ?? 40.h,
        width: width ?? 40.w,
        //padding: EdgeInsets.only(top: 12.h, bottom: 11.h, left: 10.w, right: 10.w),
        decoration: BoxDecoration(
            color: fillColor,
            border: showBorder!
                ? Border.all(color: AppColors.generalTertiary)
                : null,
            shape: boxShape ?? BoxShape.rectangle,
            borderRadius: boxShape == BoxShape.circle
                ? null
                : BorderRadius.circular(borderRadius ?? kBorderRadius8)),
        child: isCenterAligned == true
            ? Center(
                child: SvgPicture.asset(
                  svg,
                  height: iconSize ?? 20.h,
                  width: iconSize ?? 20.w,
                  fit: BoxFit.scaleDown,
                  color: iconColor,
                ),
              )
            : SvgPicture.asset(
                svg,
                height: iconSize ?? 20.h,
                width: iconSize ?? 20.w,
                fit: BoxFit.scaleDown,
                color: iconColor,
              ),
      ),
    );
  }
}
