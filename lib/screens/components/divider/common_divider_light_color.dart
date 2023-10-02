import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CommonDividerLightColor extends StatelessWidget {
  final Color? color;
  final double? height;
  final double? padding;

  const CommonDividerLightColor(
      {super.key, this.color, this.height, this.padding = 0.0});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: padding!),
      child: Divider(
        color: color ?? AppColors.generalDisabled,
        height: height ?? 16.h,
        thickness: 1,
      ),
    );
  }
}
