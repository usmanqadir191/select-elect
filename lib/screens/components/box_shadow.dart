import 'package:flutter/material.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CustomBoxShadow {
  static BoxShadow boxShadow(
      {Color? color,
      double? blurRadius,
      double? spreadRadius,
      Offset? offset}) {
    return BoxShadow(
      color: color ?? AppColors.primary.withOpacity(0.04),
      blurRadius: blurRadius ?? 4,
      spreadRadius: spreadRadius ?? 0,
      offset: offset ?? const Offset(0, 4),
    );
  }
}
