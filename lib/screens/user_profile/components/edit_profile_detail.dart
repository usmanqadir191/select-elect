import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class EditProfileDetail extends StatelessWidget {
  final String iconUrl, mainText;
  final double? width;
  const EditProfileDetail(
      {super.key, required this.iconUrl, required this.mainText, this.width});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 12.h),
      child: Row(
        children: [
          SvgPicture.asset(
            iconUrl,
            width: 20.w,
            height: 20.w,
          ),
          WidgetSpacer(
            width: 16.w,
          ),
          Expanded(
            // width: width ?? 310.w,
            child: Text(
              mainText,
              style: AppTextStyle.bodyNormalRegular,
            ),
          ),
        ],
      ),
    );
  }
}
