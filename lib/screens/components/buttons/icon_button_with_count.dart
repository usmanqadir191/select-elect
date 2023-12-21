import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';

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
          icon: SvgDisplayComponent(
            iconPath: iconPath,
            height: iconHeight ?? 20.h,
            width: iconWidth ?? 20.h,
            color: color,
          ),
        ),
        if (countWithUnit != null)
          InkWell(
            onTap: textOnTap,
            child: Padding(
              padding: Directionality.of(context) == TextDirection.ltr
                  ? EdgeInsets.only(top: 6.h, bottom: 6.h, left: 2.w, right: 6.w)
                  : EdgeInsets.only(top: 6.h, bottom: 6.h, left: 6.w, right: 2.w),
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
