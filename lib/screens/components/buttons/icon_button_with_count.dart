import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class IconButtonWithCount extends StatelessWidget {
  final String? countWithUnit;
  final String iconPath;
  final double? iconHeight;
  final double? iconWidth;
  final Color? color;
  final Function()? iconOnTap;
  final Function()? textOnTap;

  const IconButtonWithCount(
      {Key? key,
      this.countWithUnit,
      this.iconHeight,
      this.iconWidth,
      this.color,
      this.iconOnTap,
      this.textOnTap,
      required this.iconPath})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.start,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: iconOnTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 5.h),
            child: SvgDisplayComponent(
              iconPath: iconPath!,
              height: iconHeight ?? 20.h,
              width: iconWidth ?? 20.w,
              color: color,
            ),
          ),
        ),
        WidgetSpacer(
          width: 8.w,
        ),
        if (countWithUnit != null)
          GestureDetector(
            onTap: textOnTap,
            child: Padding(
              padding: EdgeInsets.symmetric(horizontal: 1.w, vertical: 5.h),
              child: Text(
                countWithUnit!,
                style: AppTextStyle.captionMedium
                    .copyWith(fontSize: 12.sp, color: color),
              ),
            ),
          )
      ],
    );
  }
}
