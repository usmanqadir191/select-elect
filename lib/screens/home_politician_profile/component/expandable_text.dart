import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

// class ExpandableText extends StatefulWidget {
//   final String? text;
//   final double max;
//   const ExpandableText({Key? key, this.text, required this.max}) : super(key: key);
//
//   @override
//   _ExpandableTextState createState() => _ExpandableTextState();
// }
//
// class _ExpandableTextState extends State<ExpandableText> {
//   bool isOpen = false;
//
//   @override
//   Widget build(BuildContext context) {
//     return
//   }
// }

class ExpandableText extends StatelessWidget {
  final String? text;
  final double max;
  const ExpandableText({super.key, this.text, required this.max});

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
                      style: AppTextStyle.bodySmallRegular
                          .copyWith(color: AppColors.generalPrimary, fontSize: 14.sp),
                      children: [
                        TextSpan(
                          recognizer: TapGestureRecognizer()
                            ..onTap = () {
                              homeController.updatePoliticianAboutSeeMore();
                            },
                          text: " See less",
                          style: AppTextStyle.bodySmallBold
                              .copyWith(color: AppColors.secondary500, fontSize: 14.sp),
                        ),
                        // WidgetSpan(
                        //   child: InkWell(
                        //     onTap: () {
                        //       homeController.updatePoliticianAboutSeeMore();
                        //     },
                        //     child: Text(
                        //       " See less",
                        //       style: AppTextStyle.bodySmallBold
                        //           .copyWith(color: AppColors.secondary500, fontSize: 14.sp),
                        //     ),
                        //   ),
                        // )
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
                    style: AppTextStyle.bodySmallRegular
                        .copyWith(color: AppColors.generalPrimary, fontSize: 14.sp),
                    children: [
                      TextSpan(
                        recognizer: TapGestureRecognizer()
                          ..onTap = () {
                            homeController.updatePoliticianAboutSeeMore();
                          },
                        text: "See more",
                        style: AppTextStyle.bodySmallBold
                            .copyWith(color: AppColors.secondary500, fontSize: 14.sp),
                      ),
                    ]),
              ),
            );
    });
  }
}
