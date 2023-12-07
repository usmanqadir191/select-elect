import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class AppBarActionButton extends StatelessWidget {
  final Function() onTap;
  final String svg;
  final Color? backgroundColor;

  const AppBarActionButton({
    super.key,
    required this.onTap,
    required this.svg,
    this.backgroundColor,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: backgroundColor,
      shape: const CircleBorder(),
      // clipBehavior: Clip.hardEdge,
      child: InkWell(
        onTap: onTap,
        child: SvgPicture.asset(
          svg,
          height: 16.h,
          width: 16.h,
          fit: BoxFit.scaleDown,
        ),
      ),
    );
  }
}
