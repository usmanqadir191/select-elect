import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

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
        InkWell(
          onTap: iconOnTap,
          child: Padding(
            padding: iconPadding ??
                EdgeInsets.symmetric(horizontal: 1.w, vertical: 5.h),
            child: SvgDisplayComponent(
              iconPath: iconPath,
              height: iconHeight ?? 20.h,
              width: iconWidth ?? 20.h,
              color: color,
            ),
          ),
        ),
        if (iconPadding == null)
          WidgetSpacer(
            width: 8.w,
          ),
        if (countWithUnit != null)
          InkWell(
            onTap: textOnTap,
            child: Padding(
              padding: textPadding ??
                  EdgeInsets.symmetric(horizontal: 1.w, vertical: 5.h),
              child: Text(
                countWithUnit!,
                style: AppTextStyle.bodySmallMedium.copyWith(color: color),
              ),
            ),
          )
      ],
    );
  }
}
