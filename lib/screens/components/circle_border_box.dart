import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CircleBorderedBox extends StatelessWidget {
  final Color? borderColor;
  final Widget child;

  const CircleBorderedBox({Key? key, this.borderColor, required this.child})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: borderColor ?? AppColors.generalTertiary)),
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 10.h, horizontal: 10.w),
        child: child,
      ),
    );
  }
}
