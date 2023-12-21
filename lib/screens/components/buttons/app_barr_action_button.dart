import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBarActionButton extends StatelessWidget {
  final Function() onTap;
  final String svg;
  final Color? backgroundColor;
  final double? iconSize;

  const AppBarActionButton({
    super.key,
    required this.onTap,
    required this.svg,
    this.backgroundColor,
    this.iconSize,
  });

  @override
  Widget build(BuildContext context) {
    return IconButton(
        splashColor: Colors.transparent,
        splashRadius: 4.w,
        padding: EdgeInsets.zero,
        icon: SvgPicture.asset(
          svg,
          height: iconSize ?? 18.h,
          width: iconSize ?? 18.h,
        ),
        onPressed: onTap);
  }
}
