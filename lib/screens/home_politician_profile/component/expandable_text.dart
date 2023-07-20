import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class ExpandableText extends StatelessWidget {
  final String? text;
  final double max;
  final String? expandTextName;
  final String? collapseTextName;

  const ExpandableText(
      {super.key,
      this.text,
      required this.max,
      this.expandTextName,
      this.collapseTextName});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return homeController.isSeeMore.isTrue
          ? SizedBox(
              child: Align(
                alignment: Alignment.centerLeft,
                child: RichText(
                  textAlign: TextAlign.start,
                  text: TextSpan(
                      text: text,
                      style: AppTextStyle.bodyNormalRegular.copyWith(
                          color: AppColors.generalPrimary,
                          fontSize: 16.sp,
                          height: 1.5),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              homeController.updatePoliticianAboutSeeMore();
                            },
                          text: collapseTextName ?? " See less",
                          style: AppTextStyle.bodyNormalBold.copyWith(
                              color: AppColors.secondary500,
                              fontSize: 16.sp,
                              height: 1.5),
                        ),
                      ]),
                ),
              ),
            )
          : Align(
              alignment: Alignment.topRight,
              child: RichText(
                textAlign: TextAlign.start,
                text: TextSpan(
                    text:
                        "${text!.substring(0, int.parse("${(text!.length * max).toInt()}"))}  ",
                    style: AppTextStyle.bodyNormalRegular.copyWith(
                        color: AppColors.generalPrimary,
                        fontSize: 16.sp,
                        height: 1.5),
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            homeController.updatePoliticianAboutSeeMore();
                          },
                        text: expandTextName ?? "See more",
                        style: AppTextStyle.bodyNormalBold.copyWith(
                            color: AppColors.secondary500, fontSize: 16.sp),
                      ),
                    ]),
              ),
            );
    });
  }
}
