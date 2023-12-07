import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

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
            WidgetSpacer(
              height: 16.h,
            ),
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
