import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonInfoTile extends StatelessWidget {
  final String svg, data;
  final bool? showAngleRight;
  final int? maxLines;

  const CommonInfoTile({
    super.key,
    required this.svg,
    required this.data,
    this.showAngleRight = true,
    this.maxLines,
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
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              SvgPicture.asset(
                svg,
                height: 20,
                width: 20,
              ),
              WidgetSpacer(
                width: 16.w,
              ),
              Expanded(
                flex: 4,
                child: Text(
                  data,
                  style:
                      AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
                ),
              ),
              if (showAngleRight == true)
                SvgPicture.asset(
                  AppAssets.angleRight,
                ),
            ],
          ),
        ],
      ),
    );
  }
}
