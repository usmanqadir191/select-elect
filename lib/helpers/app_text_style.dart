import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';

class AppTextStyle {
  static TextStyle headingH6 = TextStyle(
    fontWeight: FontWeight.w600,
    fontFamily: kRoboto,
    color: AppColors.generalPrimary,
    fontSize: 20.sp,
    height: 1.4,
  );

  static TextStyle bodyNormalBold = TextStyle(
    fontWeight: FontWeight.w700,
    fontFamily: kRoboto,
    color: AppColors.generalPrimary,
    fontSize: 16.sp,
    height: 1.4,
  );
  static TextStyle bodyNormalRegular = TextStyle(
    fontWeight: FontWeight.w400,
    height: 1.4,
    color: AppColors.generalPrimary,
    fontSize: 16.sp,
    fontFamily: kRoboto,
  );
  static TextStyle bodyNormalMedium = TextStyle(
    fontWeight: FontWeight.w500,
    height: 1.4,
    fontSize: 16.sp,
    color: AppColors.generalPrimary,
    fontFamily: kRoboto,
  );

  static const TextStyle headingsH4 = TextStyle(
    fontWeight: FontWeight.w700,
    fontFamily: kRoboto,
    color: AppColors.generalPrimary,
    height: 1.4,
  );
  static TextStyle headingsH5 = TextStyle(
    fontWeight: FontWeight.w700,
    fontFamily: kRoboto,
    fontSize: 24.sp,
    color: AppColors.generalPrimary,
    height: 1.4,
  );

  static TextStyle bodySmallMedium = TextStyle(
    fontWeight: FontWeight.w500,
    color: AppColors.generalPrimary,
    fontFamily: kRoboto,
    fontSize: 14.sp,
    height: 1.4,
  );

  static TextStyle bodySmallBold = TextStyle(
    fontWeight: FontWeight.w700,
    color: AppColors.generalPrimary,
    fontFamily: kRoboto,
    fontSize: 14.sp,
    height: 1.4,
  );

  static TextStyle bodySmallRegular = TextStyle(
    fontWeight: FontWeight.w400,
    color: AppColors.generalPrimary,
    fontFamily: kRoboto,
    fontSize: 14.sp,
    height: 1.4,
  );

  static TextStyle captionRegular = TextStyle(
    fontWeight: FontWeight.w400,
    color: AppColors.generalPrimary,
    fontFamily: kRoboto,
    fontSize: 12.sp,
    height: 1.4,
  );

  static TextStyle captionMedium = TextStyle(
    fontWeight: FontWeight.w500,
    color: AppColors.generalPrimary,
    fontFamily: kRoboto,
    fontSize: 12.sp,
    height: 1.4,
  );

  static TextStyle captionBold = TextStyle(
    fontWeight: FontWeight.w700,
    color: AppColors.generalPrimary,
    fontFamily: kRoboto,
    fontSize: 12.sp,
    height: 1.4,
  );
}
