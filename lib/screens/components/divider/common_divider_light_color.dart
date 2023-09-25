import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CommonDividerLightColor extends StatelessWidget {
  final Color? color;
  final double? height;

  const CommonDividerLightColor({super.key, this.color, this.height});

  @override
  Widget build(BuildContext context) {
    return Divider(
      color: color ?? AppColors.generalDisabled,
      height: height ?? 16.h,
      thickness: 1,
    );
  }
}
