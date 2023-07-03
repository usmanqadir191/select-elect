import 'package:flutter/material.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';

class AppTextStyle {
  static const TextStyle bodyNormalBold = TextStyle(
    fontWeight: FontWeight.w700,
    fontFamily: kRoboto,
    color: AppColors.generalPrimary,
  );
  static const TextStyle bodyNormalRegular = TextStyle(
    fontWeight: FontWeight.w400,
    color: AppColors.generalPrimary,
    fontFamily: kRoboto,
  );

}