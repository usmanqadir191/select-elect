import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class GeneralExpandableText extends StatelessWidget {
  final String? text;
  final double? max;
  final bool? isExpanded;
  final Color? expandableTextColor;
  final Color? actionTextColor;
  final TextStyle? mainTextStyle, seeTextStyle;
  final Function()? onTap, lessOnTap;
  final String? expandTextName;
  final String? collapseTextName;
  final double? lineHeight;

  const GeneralExpandableText(
      {super.key,
      this.text,
      this.max,
      this.expandTextName,
      this.collapseTextName,
      this.isExpanded,
      this.onTap,
      this.expandableTextColor,
      this.actionTextColor,
      this.lineHeight,
      this.mainTextStyle,
      this.seeTextStyle,
      this.lessOnTap});

  @override
  Widget build(BuildContext context) {
    return isExpanded == true
        ? SizedBox(
            width: double.infinity,
            child: RichText(
              textAlign: TextAlign.start,
              text: TextSpan(
                  text: text,
                  style: mainTextStyle ??
                      AppTextStyle.bodySmallRegular.copyWith(
                        color: expandableTextColor ?? AppColors.generalPrimary,
                        fontSize: 14.sp,
                        height: lineHeight,
                      ),
                  children: [
                    TextSpan(
                      recognizer: TapGestureRecognizer()..onTap = lessOnTap,
                      text: collapseTextName ?? " See less",
                      style: seeTextStyle ??
                          AppTextStyle.bodySmallBold.copyWith(
                            color: actionTextColor ?? AppColors.secondary500,
                            fontSize: 14.sp,
                          ),
                    ),
                  ]),
            ),
          )
        : RichText(
            textAlign: TextAlign.start,
            text: TextSpan(
                text: max != null
                    ? text?.substring(0, ((text?.length ?? 1) * max!).toInt())
                    : "${text!.substring(0, int.parse("${(text?.length ?? 0) > 150 ? (150).toInt() : (text?.length ?? 0)}"))}  ",
                style: mainTextStyle ??
                    AppTextStyle.bodySmallRegular.copyWith(
                      color: expandableTextColor ?? AppColors.generalPrimary,
                      fontSize: 14.sp,
                      height: lineHeight,
                    ),
                children: [
                  if (max != null && max != 1)
                    TextSpan(
                      recognizer: TapGestureRecognizer()..onTap = onTap,
                      text: expandTextName ?? " See more",
                      style: seeTextStyle ??
                          AppTextStyle.bodySmallBold.copyWith(
                            color: actionTextColor ?? AppColors.secondary500,
                            fontSize: 14.sp,
                          ),
                    )
                  else if ((text?.length ?? 0) > 150)
                    TextSpan(
                      recognizer: TapGestureRecognizer()..onTap = onTap,
                      text: expandTextName ?? "See more",
                      style: seeTextStyle ??
                          AppTextStyle.bodySmallBold.copyWith(
                            color: actionTextColor ?? AppColors.secondary500,
                            fontSize: 14.sp,
                          ),
                    ),
                ]),
          );
  }
}
