import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/text_button.dart';

class IconButtonWithCount extends StatelessWidget {
  final String? countWithUnit;
  final String iconPath;
  final double? iconHeight;
  final double? iconWidth;
  final Color? color;
  final Function()? iconOnTap;
  final EdgeInsets? iconPadding;
  final EdgeInsets? textPadding;
  final Function()? textOnTap;

  const IconButtonWithCount(
      {Key? key,
      this.countWithUnit,
      this.iconHeight,
      this.iconWidth,
      this.color,
      this.iconOnTap,
      this.textOnTap,
      required this.iconPath,
      this.iconPadding,
      this.textPadding})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        IconButton(
          onPressed: iconOnTap,
          padding: EdgeInsets.zero,
          splashColor: Colors.transparent,
          splashRadius: 15.w,
          icon: CommonIconButton(
              iconSize: iconHeight ?? 20.h, svg: iconPath, showBorder: false, onTap: iconOnTap),
        ),
        if (countWithUnit != null)
          TextButtonWidget(
            onTap: textOnTap,
            label: countWithUnit!,
            textStyle: AppTextStyle.bodySmallMedium.copyWith(color: color),
          )
      ],
    );
  }
}
