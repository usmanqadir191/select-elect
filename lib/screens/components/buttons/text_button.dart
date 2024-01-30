import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class TextButtonWidget extends StatelessWidget {
  final TextStyle? textStyle;
  final String? label;
  final Color? color;
  final Function()? onTap;

  const TextButtonWidget({
    Key? key,
    this.label,
    this.color,
    this.textStyle,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: onTap,
        child: Padding(
          padding: EdgeInsets.symmetric(horizontal: 10.w, vertical: 4.h),
          child: Text(
            label ?? "",
            style:
                textStyle ?? AppTextStyle.bodySmallMedium.copyWith(fontSize: 14.sp, color: color),
          ),
        ),
      ),
    );
  }
}
