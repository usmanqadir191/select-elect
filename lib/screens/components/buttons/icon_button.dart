import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CommonIconButton extends StatelessWidget {
  final String svg;
  final Function() onTap;
  final bool? showBorder;
  final double? splashRadius;

  const CommonIconButton(
      {super.key,
      required this.svg,
      required this.onTap,
      this.showBorder = true,
      this.splashRadius});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            border: showBorder!
                ? Border.all(color: AppColors.generalTertiary)
                : null,
            borderRadius: BorderRadius.circular(kBorderRadius8)),
        child: IconButton(
          onPressed: onTap,
          icon: SvgPicture.asset(svg),
          splashRadius: splashRadius,
          padding: EdgeInsets.all(showBorder! ? 10 : 0),
        ),
      ),
    );
  }
}
