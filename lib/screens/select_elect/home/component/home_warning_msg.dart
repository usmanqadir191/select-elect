import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/space_constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';

class HomeWarningMSG extends StatelessWidget {
  final String imageName, heading, subText;
  final String? secondaryText;
  final Function()? onTap, crossOnTap;
  final bool showSecondaryText;
  final Color textColor, bgColor;
  const HomeWarningMSG({
    super.key,
    required this.imageName,
    required this.heading,
    required this.subText,
    this.secondaryText,
    this.onTap,
    required this.showSecondaryText,
    required this.bgColor,
    required this.textColor,
    this.crossOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color: showSecondaryText == false ? bgColor : AppColors.primary100,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Row(
            children: [
              SvgPicture.asset(
                  showSecondaryText == false ? imageName : AssetNames.info),
              sizeW12sp,
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    showSecondaryText == false ? heading : "Complete Profile",
                    style: AppTextStyle.bodyNormalBold.copyWith(
                        fontSize: 16.sp,
                        color: showSecondaryText == false
                            ? textColor
                            : AppColors.primary),
                  ),
                  SizedBox(
                    width: showSecondaryText == false ? 280.w : null,
                    child: Text(
                      showSecondaryText == false ? subText : "Add your details",
                      style: AppTextStyle.bodyNormalRegular.copyWith(
                          fontSize: 14.sp, color: AppColors.generalPrimary),
                    ),
                  )
                ],
              ),
            ],
          ),
          showSecondaryText == true
              ? Row(
                  children: [
                    GestureDetector(
                      onTap: onTap,
                      child: Text(
                        "Go to Profile",
                        style: AppTextStyle.bodyNormalBold
                            .copyWith(color: AppColors.primary700),
                      ),
                    ),
                    GestureDetector(
                      onTap: crossOnTap,
                      child: Container(
                        margin: EdgeInsets.only(left: 12.w),
                        child: SvgPicture.asset(
                          AssetNames.cross,
                          width: 32.w,
                          height: 32.w,
                        ),
                      ),
                    ),
                  ],
                )
              : const SizedBox(),
        ],
      ),
    );
  }
}
