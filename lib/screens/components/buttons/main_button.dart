import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/configs/size_config.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class MainButton extends StatelessWidget {
  final String title;
  final TextStyle? titleStyle;
  final Color? color;
  final Color? textColor;
  final double? height;
  final double? width;
  final double? borderRadius;
  final bool? isOutlined;
  final Color? borderColor;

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
      this.textColor})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isOutlined ?? false) {
      return Container(
        height: height ?? 40.sp,
        width: width ?? SizeConfig.screenWidth,
        decoration: BoxDecoration(
            color: color ?? AppColors.primary,
            borderRadius:
                BorderRadius.circular(borderRadius ?? kBorderRadius8)),
        child: Center(
          child: Text(
            title,
            style: titleStyle ?? AppTextStyle.bodyNormalBold as TextStyle,
          ),
        ),
      );
    } else {
      return Container(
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
            style: titleStyle ?? AppTextStyle.bodyNormalBold as TextStyle,
          ),
        ),
      );
    }
  }
}
