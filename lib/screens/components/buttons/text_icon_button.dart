import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';

class TextIconButton extends StatelessWidget {
  final Function()? onPressed;
  final String iconPath;
  final double? height;
  final double? width;
  final TextStyle? textStyle;
  final String? label;
  final Color? color;

  const TextIconButton(
      {Key? key,
      this.onPressed,
      required this.iconPath,
      this.label,
      this.color,
      this.height,
      this.width,
      this.textStyle})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return TextButton.icon(
        onPressed: onPressed,
        style: ButtonStyle(
            padding: MaterialStateProperty.all(const EdgeInsets.all(0))),
        icon: SvgDisplayComponent(
          iconPath: iconPath,
          height: height ?? 17.14.h,
          width: width ?? 20.w,
          color: color,
        ),
        label: Padding(
          padding: EdgeInsets.symmetric(horizontal: 5.w),
          child: Text(
            label ?? "",
            style: textStyle ??
                AppTextStyle.bodySmallMedium
                    .copyWith(fontSize: 14.sp, color: color),
          ),
        ));
  }
}
