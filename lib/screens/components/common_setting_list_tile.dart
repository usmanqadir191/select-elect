import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonSettingListTile extends StatelessWidget {
  final String title, iconUrl;
  final Function() onTap;
  const CommonSettingListTile(
      {super.key, required this.title, required this.iconUrl, required this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Padding(
        padding: EdgeInsets.symmetric(vertical: 12.h),
        child: Row(
          children: [
            SvgPicture.asset(
              iconUrl,
              height: 22.h,
              width: 22.h,
              fit: BoxFit.contain,
            ),
            WidgetSpacer(
              width: 16.w,
            ),
            Expanded(
              child: Text(
                title,
                style: AppTextStyle.bodyNormalRegular,
              ),
            ),
            SvgPicture.asset(AppAssets.arrowForward),
          ],
        ),
      ),
    );
  }
}
