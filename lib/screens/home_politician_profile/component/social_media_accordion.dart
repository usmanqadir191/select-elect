import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/circle_border_box.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class SocialMediaAccordion extends StatelessWidget {
  final String? facebookLink;
  final String? linkedInLink;
  final String? twitterLink;
  final String? youtubeLink;

  const SocialMediaAccordion(
      {super.key, this.facebookLink, this.linkedInLink, this.twitterLink, this.youtubeLink});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        if (facebookLink?.isNotEmpty ?? false)
          GestureDetector(
            onTap: () {
              functionToLaunchURL(facebookLink!);
            },
            child: CircleBorderedBox(
                child: Center(
              child: Padding(
                padding: EdgeInsets.only(right: 5.w),
                child: Padding(
                  padding: EdgeInsets.all(3.h),
                  child: SvgPicture.asset(
                    AppAssets.facebookSvg,
                    height: 25.w,
                    width: 25.w,
                  ),
                ),
              ),
            )),
          ),
        if (facebookLink?.isNotEmpty ?? false)
          WidgetSpacer(
            width: 16.w,
          ),
        if (twitterLink?.isNotEmpty ?? false)
          GestureDetector(
            onTap: () {
              functionToLaunchURL(twitterLink!);
            },
            child: CircleBorderedBox(
                child: Center(
              child: Padding(
                padding: EdgeInsets.all(3.h),
                child: SvgPicture.asset(
                  AppAssets.twitterSvg,
                  height: 25.w,
                  width: 25.w,
                ),
              ),
            )),
          ),
        if (twitterLink?.isNotEmpty ?? false)
          WidgetSpacer(
            width: 16.w,
          ),
        if (youtubeLink?.isNotEmpty ?? false)
          GestureDetector(
            onTap: () {
              functionToLaunchURL(youtubeLink!);
            },
            child: CircleBorderedBox(
                child: Center(
              child: Padding(
                padding: EdgeInsets.all(8.h),
                child: SvgPicture.asset(
                  AppAssets.youtubeSvG,
                  height: 17.h,
                  width: 17.h,
                ),
              ),
            )),
          ),
        if (youtubeLink?.isNotEmpty ?? false)
          WidgetSpacer(
            width: 16.w,
          ),
        if (linkedInLink?.isNotEmpty ?? false)
          GestureDetector(
            onTap: () {
              functionToLaunchURL(linkedInLink!);
            },
            child: CircleBorderedBox(
                child: Center(
              child: Padding(
                padding: EdgeInsets.all(6.h),
                child: SvgPicture.asset(
                  AppAssets.linkedIcon,
                  height: 20.w,
                  width: 20.w,
                ),
              ),
            )),
          ),
      ],
    );
  }
}
