import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonEventButton extends StatelessWidget {
  final String title;
  final TextStyle? titleStyle;
  final String? iconPath;
  final bool? isBefore;
  final bool? isActive;
  final Color? color;
  final Color? textColor;
  final double? height;
  final double? width;
  final double? borderRadius;
  final Color? borderColor;
  final Color? iconColor;
  final Function()? onTap;
  final double? iconHeight;
  final double? iconWidth;
  final MainAxisAlignment? mainAxisAlignment;
  final EdgeInsetsGeometry? padding;

  const CommonEventButton(
      {Key? key,
      required this.title,
      this.color,
      this.height,
      this.width,
      this.borderRadius,
      this.borderColor,
      this.titleStyle,
      this.textColor,
      this.iconPath,
      this.isBefore,
      this.iconColor,
      this.onTap,
      this.isActive,
      this.mainAxisAlignment,
      this.iconHeight,
      this.iconWidth,
      this.padding})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: isActive == true ? onTap : null,
        child: Container(
          height: height ?? 44.h,
          padding: padding ?? EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          decoration: BoxDecoration(
            color: color,
            borderRadius: BorderRadius.circular(borderRadius ?? kBorderRadius8),
          ),
          child: Row(
            mainAxisAlignment: mainAxisAlignment ?? MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (isBefore ?? false)
                if (iconPath != null)
                  SvgDisplayComponent(
                    iconPath: iconPath ?? "",
                    color: iconColor,
                    height: iconHeight,
                    width: iconWidth,
                  )
                else
                  const SizedBox(
                    height: 0,
                  ),
              if (mainAxisAlignment != null)
                WidgetSpacer(
                  width: 8.w,
                ),
              Text(
                title,
                style: titleStyle ??
                    AppTextStyle.bodyNormalBold
                        .copyWith(color: textColor ?? AppColors.generalPrimary),
              ),
              if (mainAxisAlignment != null)
                WidgetSpacer(
                  width: 8.w,
                ),
              if (isBefore == false && iconPath != null)
                SvgDisplayComponent(
                  iconPath: iconPath ?? "",
                  color: iconColor,
                  height: iconHeight,
                  width: iconWidth,
                )
              else
                const SizedBox(
                  height: 0,
                ),
            ],
          ),
        ),
      ),
    );
  }
}
