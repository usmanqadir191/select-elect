import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/configs/size_config.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class MainButton extends StatelessWidget {
  final String title;
  final bool? isActive;
  final TextStyle? titleStyle;
  final Color? color;
  final Color? textColor;
  final double? height;
  final double? width;
  final double? borderRadius;
  final bool? isOutlined;
  final Color? borderColor;
  final Function()? onTap;

  const MainButton(
      {Key? key,
      required this.title,
      this.color,
      this.height,
      this.width,
      this.borderRadius,
      this.isOutlined,
      this.borderColor,
      this.titleStyle,
      this.textColor,
      this.isActive,
      this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isOutlined != true) {
      return InkWell(
        onTap: onTap,
        child: Container(
          height: height ?? 48.sp,
          width: width ?? SizeConfig.screenWidth,
          decoration: BoxDecoration(
              color: isActive != true
                  ? AppColors.generalDisabled
                  : color ?? AppColors.primary,
              borderRadius:
                  BorderRadius.circular(borderRadius ?? kBorderRadius8)),
          child: Center(
            child: Text(
              title,
              style: titleStyle ??
                  AppTextStyle.bodyNormalBold.copyWith(
                      color: isActive != true
                          ? AppColors.generalOnDisabled
                          : textColor ?? AppColors.primary),
            ),
          ),
        ),
      );
    } else {
      return InkWell(
        onTap: onTap,
        child: Container(
          height: height ?? 40.sp,
          width: width ?? SizeConfig.screenWidth,
          decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(
                color: AppColors.generalTertiary,
              ),
              borderRadius:
                  BorderRadius.circular(borderRadius ?? kBorderRadius8)),
          child: Center(
            child: Text(
              title,
              style: titleStyle ?? AppTextStyle.bodyNormalBold,
            ),
          ),
        ),
      );
    }
  }
}
