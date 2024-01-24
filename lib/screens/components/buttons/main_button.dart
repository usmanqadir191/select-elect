import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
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
  final EdgeInsetsGeometry? padding;
  final double? borderRadius;
  final bool? isOutlined;
  final Color? borderColor;
  final String? icon;
  final bool? isIconLeft;
  final Function()? onTap;

  const MainButton(
      {Key? key,
      required this.title,
      this.color,
      this.height,
      this.width,
      this.borderRadius,
      this.isOutlined,
      this.padding,
      this.borderColor,
      this.titleStyle,
      this.textColor,
      this.isActive,
      this.onTap,
      this.icon,
      this.isIconLeft = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
        onPressed: isActive == true ? onTap : null,
        clipBehavior: Clip.none,
        style: ElevatedButton.styleFrom(
            elevation: 0,
            minimumSize: Size(width ?? double.minPositive, height ?? 44.h),
            backgroundColor: isOutlined == true ? AppColors.background : color ?? AppColors.primary,
            foregroundColor:
                isOutlined == true ? AppColors.generalDisabled : color ?? AppColors.primary,
            disabledForegroundColor: AppColors.generalDisabled,
            side: isOutlined == true
                ? BorderSide(color: borderColor ?? AppColors.generalTertiary, width: 1.w)
                : BorderSide.none,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(borderRadius ?? kBorderRadius8),
            )),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            Padding(
              padding: EdgeInsets.only(bottom: 1.h),
              child: Text(
                title,
                style: titleStyle ??
                    AppTextStyle.bodyNormalBold.copyWith(
                        color: isActive != true
                            ? AppColors.generalOnDisabled
                            : textColor ?? AppColors.white),
                textAlign: TextAlign.center,
              ),
            ),
          ],
        ));
  }
}
