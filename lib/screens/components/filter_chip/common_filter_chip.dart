import 'dart:developer';

import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonFilterChip extends StatelessWidget {
  final String text;
  final Color bgColor;
  final Color textColor;
  final bool? showDropDown;
  const CommonFilterChip(
      {Key? key,
      required this.text,
      required this.bgColor,
      required this.textColor,
      this.showDropDown})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Container(
          //width: 80.w,
          padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
          decoration: BoxDecoration(
              color: bgColor,
              borderRadius: BorderRadius.circular(50.r),
              border: Border.all(color: AppColors.generalTertiary)),
          child: Center(
              child: Text(
            text,
            style: AppTextStyle.captionMedium.copyWith(
              color: textColor,
            ),
          )),
        ),
        if (showDropDown == true)
          GestureDetector(
            onTap: () {
              log("message");
            },
            child: Container(
              margin: EdgeInsets.only(left: 8.w),
              padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
              decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(50.r),
                  border: Border.all(color: AppColors.generalTertiary)),
              child: Row(
                children: [
                  Text(
                    AppTexts.page,
                    style: AppTextStyle.captionMedium,
                  ),
                  WidgetSpacer(
                    width: 4.w,
                  ),
                  const Icon(Icons.arrow_drop_down)
                ],
              ),
            ),
          ),
      ],
    );
  }
}
