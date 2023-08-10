import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class PartyIdeologyComponent extends StatelessWidget {
  final String? selected;
  final Function()? leftOnTap;
  final Function()? centerOnTap;
  final Function()? rightOnTap;

  const PartyIdeologyComponent(
      {Key? key,
      this.selected,
      this.leftOnTap,
      this.centerOnTap,
      this.rightOnTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12.0),
          child: Stack(
            children: [
              Container(
                height: 8.h,
                margin: EdgeInsets.symmetric(vertical: 5.h),
                padding: EdgeInsets.symmetric(horizontal: 4.w, vertical: 0),
                width: Get.width,
                decoration: BoxDecoration(
                    color: AppColors.primary100,
                    borderRadius: BorderRadius.circular(kBorderRadius8)),
              ),
              Visibility(
                  visible: selected == "Left",
                  child: Positioned(
                      left: 0, child: positionLineWithCircle(selected!))),
              Visibility(
                  visible: selected == "Center",
                  child: Positioned(
                      left: 0, child: positionLineWithCircle(selected!))),
              Visibility(
                  visible: selected == "Right",
                  child: Positioned(
                      left: 0, child: positionLineWithCircle(selected!))),
              Positioned(
                top: 4,
                bottom: 5,
                left: 0,
                right: 0,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 2.0),
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      positionCircle(selected != "Left" ? true : false),
                      positionCircle(selected == "Right" ? true : false),
                      positionCircle(false)
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              AppTexts.left,
              style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
            ),
            Text(
              AppTexts.center,
              style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
            ),
            Text(
              AppTexts.right,
              style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16.sp),
            )
          ],
        )
      ],
    );
  }

  ///static position dot
  Widget positionLineWithCircle(String type) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: type == "Left"
              ? (Get.width / (Get.width - 1.168)) * 14
              : type == "Center"
                  ? Get.width / 2.25
                  : Get.width / 1.168,
          child: Stack(
            alignment: Alignment.centerRight,
            children: [
              Container(
                height: type == "Left" ? 0 : 8.h,
                width: type == "Left"
                    ? 0
                    : type == "Center"
                        ? Get.width / 2.05
                        : double.maxFinite,
                decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(kBorderRadius8)),
              ),
              Container(
                height: 16.h,
                width: 16.h,
                decoration: const BoxDecoration(
                    shape: BoxShape.circle, color: AppColors.primary),
              ),
            ],
          ),
        ),
      ],
    );
  }

  ///static position dot
  Widget positionCircle(bool isCovered) {
    return Container(
      height: 5.h,
      width: 5.h,
      decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: isCovered ? AppColors.white : AppColors.primary),
    );
  }
}
