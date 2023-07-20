import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/circle_border_box.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class SocialMediaAccordion extends StatelessWidget {
  const SocialMediaAccordion({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleBorderedBox(
            child: SvgPicture.asset(
          AppAssets.facebookSvg,
          height: 30.h,
          width: 30.w,
        )),
        WidgetSpacer(
          width: 16.w,
        ),
        CircleBorderedBox(
            child: SvgPicture.asset(
          AppAssets.twitterSvg,
          height: 30.h,
          width: 30.w,
        )),
        WidgetSpacer(
          width: 16.w,
        ),
        CircleBorderedBox(
            child: SvgPicture.asset(
          AppAssets.facebookSvg,
          height: 30.h,
          width: 30.w,
        )),
      ],
    );
  }
}
