import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class MainButtonWithIcon extends StatelessWidget {
  final String title;
  final TextStyle? titleStyle;
  final String iconPath;
  final bool? isBefore;
  final bool? isActive;
  final Color? color;
  final Color? textColor;
  final double? height;
  final double? width;
  final double? borderRadius;
  final bool? isOutlined;
  final Color? borderColor;
  final Color? iconColor;
  final Function()? onTap;
  final double? iconHeight;
  final double? iconWidth;
  final MainAxisAlignment? mainAxisAlignment;
  final EdgeInsetsGeometry? padding;

  const MainButtonWithIcon(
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
      required this.iconPath,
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
          // height: height ?? 48.h,
          // width: width ?? SizeConfig.screenWidth,
          padding:
              padding ?? EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
          decoration: BoxDecoration(
              color: color ??
                  (isOutlined == true ? Colors.transparent : AppColors.primary),
              borderRadius:
                  BorderRadius.circular(borderRadius ?? kBorderRadius8),
              border: isOutlined == true
                  ? Border.all(color: AppColors.generalPrimary, width: 0.25)
                  : null),
          child: Row(
            mainAxisAlignment:
                mainAxisAlignment ?? MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (isBefore ?? false)
                SvgDisplayComponent(
                  iconPath: iconPath,
                  color: iconColor ??
                      (isOutlined == true
                          ? AppColors.generalPrimary
                          : AppColors.white),
                  height: iconHeight,
                  width: iconWidth,
                )
              else
                const SizedBox(),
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
              if (isBefore == false)
                SvgDisplayComponent(
                  iconPath: iconPath,
                  color: iconColor ??
                      (isOutlined == true
                          ? AppColors.generalPrimary
                          : AppColors.white),
                  height: iconHeight,
                  width: iconWidth,
                )
              else
                const SizedBox(),
            ],
          ),
        ),
      ),
    );
  }
}
