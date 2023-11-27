import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CommonRadioButton extends StatelessWidget {
  final bool selected;

  final double? iconHeight;
  final double? iconWidth;
  const CommonRadioButton(
      {super.key, this.iconHeight, this.iconWidth, required this.selected});

  @override
  Widget build(BuildContext context) {
    return SvgPicture.asset(
      selected == true ? AppAssets.checkRadioFilled : AppAssets.unchecked,
      height: iconHeight ?? 24.w,
      width: iconWidth ?? 24.w,
      fit: BoxFit.scaleDown,
    );
  }
}
