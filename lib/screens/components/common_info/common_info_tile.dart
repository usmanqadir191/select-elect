import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonInfoTile extends StatelessWidget {
  final String svg, data;

  const CommonInfoTile({
    super.key,
    required this.svg,
    required this.data,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        vertical: 12.h,
      ),
      child: Column(
        children: [
          Row(
            ///  mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              SvgPicture.asset(svg),
              WidgetSpacer(
                width: 16.w,
              ),
              Expanded(
                flex: 4,
                child: Text(
                  data,
                  style: AppTextStyle.bodySmallRegular.copyWith(fontSize: 14.sp),
                ),
              ),
              SvgPicture.asset(
                AssetNames.angleRight,
              ),
            ],
          ),
        ],
      ),
    );
  }
}
