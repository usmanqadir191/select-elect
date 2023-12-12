import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class AddToCartButton extends StatelessWidget {
  final String text;
  final Function() minusOnTap, plusOnTap;
  final EdgeInsetsGeometry? padding;
  const AddToCartButton(
      {super.key,
      required this.text,
      required this.minusOnTap,
      required this.plusOnTap,
      this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w, vertical: 2.h),
      //margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.generalTertiary),
          borderRadius: BorderRadius.circular(8.r)),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: minusOnTap,
              child: Padding(
                padding:
                    padding ?? EdgeInsets.symmetric(vertical: 10.h, horizontal: 14.w),
                child: SvgPicture.asset(
                  AppAssets.minusSvg,
                  // color: AppColors.generalPrimary,
                  width: 12.w,
                  height: 12.w,
                ),
              ),
            ),
          ),
          Text(
            text,
            style: AppTextStyle.bodySmallBold,
          ),
          Material(
            color: Colors.transparent,
            child: InkWell(
              onTap: plusOnTap,
              child: Padding(
                padding:
                    padding ?? EdgeInsets.symmetric(vertical: 10.h, horizontal: 14.w),
                child: SvgPicture.asset(
                  AppAssets.addDarkSvg,
                  //color: AppColors.generalPrimary,
                  width: 12.w,
                  height: 12.w,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
