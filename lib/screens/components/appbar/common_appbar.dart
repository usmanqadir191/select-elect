import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';

PreferredSizeWidget customAppBar({
  String? title,
  bool showBackButton = true,
  VoidCallback? onLeadingTap,
  List<Widget>? actions,
  bool? centerTitle = true,
  Widget? leadingWidget,
  Widget? titleWidget,
  double? titleSpacing,
  double? leadingWidth,
  double? elevation,
  scrollUnderElevation,
  EdgeInsetsGeometry? showButtonPadding,
  TextStyle? textStyle,
  Color? backgroundColor,
  Color? backIconColor,
  PreferredSizeWidget? bottom,
}) {
  return AppBar(
    //toolbarHeight: 56.h,
    elevation: elevation ?? 0,
    centerTitle: centerTitle,
    shadowColor: AppColors.primary700.withOpacity(0.09),
    scrolledUnderElevation: scrollUnderElevation ?? 1.0,
    backgroundColor: backgroundColor ?? AppColors.background,
    titleSpacing: titleSpacing ?? 0,
    title: (title != null)
        ? Text(
            title,
            style: textStyle ?? AppTextStyle.headingH6,
          )
        : titleWidget,
    automaticallyImplyLeading: false,
    leading: showBackButton
        ? Padding(
            padding: showButtonPadding ??
                EdgeInsets.only(
                  left: 0.w,
                ),
            child: IconButton(
              onPressed: onLeadingTap ??
                  () {
                    Get.back();
                  },
              splashRadius: 24.h,
              icon: SvgPicture.asset(
                AppAssets.arrowBack,
                height: 32.h,
                width: 32.h,
                color: backIconColor,
              ),
            ),
          )
        : leadingWidget,
    leadingWidth: leadingWidth,
    actions: actions,
    bottom: bottom,
  );
}
