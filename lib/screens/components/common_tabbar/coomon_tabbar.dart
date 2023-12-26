import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

Widget commonTabBar(
  List<Widget> tabs, {
  EdgeInsetsGeometry? padding,
  bool? isScrollable,
  TabController? controller,
  bool? showShadow = true,
}) {
  return Container(
    width: double.infinity,
    height: 56.h,
    decoration: BoxDecoration(
        color: AppColors.white,
        border: Border(
          bottom:
              BorderSide(width: 2, color: AppColors.primary.withOpacity(0.04)),
        ),
        boxShadow: showShadow == true
            ? [
                BoxShadow(
                  color: AppColors.primary.withOpacity(0.04),
                  blurRadius: 4,
                  spreadRadius: 0,
                  offset: const Offset(0, 4),
                )
              ]
            : []),
    child: TabBar(
      controller: controller,
      indicatorWeight: 2,
      isScrollable: isScrollable ?? false,
      indicatorColor: AppColors.secondary500,
      indicatorSize: TabBarIndicatorSize.tab,
      labelColor: AppColors.primary,
      tabAlignment: isScrollable == true ? TabAlignment.start : null,
      unselectedLabelColor: AppColors.generalSecondary,
      labelPadding:
          padding ?? EdgeInsets.symmetric(horizontal: 9.w, vertical: 8.h),
      labelStyle: AppTextStyle.bodySmallMedium
          .copyWith(color: AppColors.primary, fontSize: 15.sp),
      unselectedLabelStyle: AppTextStyle.bodySmallRegular
          .copyWith(color: AppColors.generalSecondary, fontSize: 15.sp),
      tabs: tabs,
    ),
  );
}
