import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/configs/size_config.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';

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
      this.isActive})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    if (isOutlined != true) {
      return InkWell(
        onTap: isActive == true ? onTap : null,
        child: Container(
          height: height ?? 48.sp,
          width: width ?? SizeConfig.screenWidth,
          decoration: BoxDecoration(
              color: color ?? AppColors.primary,
              borderRadius:
                  BorderRadius.circular(borderRadius ?? kBorderRadius8)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.sp),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (isBefore ?? false)
                  SvgDisplayComponent(
                    iconPath: iconPath,
                    color: iconColor,
                  )
                else
                  const SizedBox(),
                Text(
                  title,
                  style: titleStyle ??
                      AppTextStyle.bodyNormalBold.copyWith(
                          color: textColor ?? AppColors.generalPrimary),
                ),
                if (!(isBefore ?? false))
                  SvgDisplayComponent(
                    iconPath: iconPath,
                    color: iconColor,
                  )
                else
                  const SizedBox(),
              ],
            ),
          ),
        ),
      );
    } else {
      return InkWell(
        onTap: isActive == true ? onTap : null,
        child: Container(
          height: height ?? 48.sp,
          width: width ?? SizeConfig.screenWidth,
          decoration: BoxDecoration(
              color: Colors.transparent,
              border: Border.all(
                color: AppColors.generalTertiary,
              ),
              borderRadius:
                  BorderRadius.circular(borderRadius ?? kBorderRadius8)),
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 15.sp),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                if (isBefore ?? false)
                  SvgDisplayComponent(
                    iconPath: iconPath,
                  )
                else
                  const SizedBox(),
                Text(
                  title,
                  style: titleStyle ??
                      AppTextStyle.bodyNormalBold.copyWith(
                          color: textColor ?? AppColors.generalPrimary),
                ),
                if (!(isBefore ?? false))
                  SvgDisplayComponent(
                    iconPath: iconPath,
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
}
