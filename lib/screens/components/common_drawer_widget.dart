import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class CommonDrawerWidget extends StatelessWidget {
  final String heading, iconSvg;
  final Function() onTap;
  const CommonDrawerWidget(
      {super.key, required this.heading, required this.iconSvg, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GestureDetector(
        onTap: onTap,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgPicture.asset(iconSvg),
            Text(
              heading,
              style: AppTextStyle.bodySmallRegular,
            ),
          ],
        ),
      ),
    );
  }
}
