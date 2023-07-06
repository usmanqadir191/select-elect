import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CommonIconButton extends StatelessWidget {
  final String svg;
  final Function() onTap;
  const CommonIconButton({super.key, required this.svg, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        decoration: BoxDecoration(
            border: Border.all(color: AppColors.generalTertiary),
            borderRadius: BorderRadius.circular(kBorderRadius8)),
        child: IconButton(
          onPressed: onTap,
          icon: SvgPicture.asset(svg),
          padding: const EdgeInsets.all(10),
        ),
      ),
    );
  }
}
