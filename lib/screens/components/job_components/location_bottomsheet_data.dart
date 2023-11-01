import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/text_field/common_textfield_with_label.dart';

class LocationBottomSheetData extends StatelessWidget {
  const LocationBottomSheetData({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        GestureDetector(
          onTap: () {
            Get.back();
          },
          child: Container(
            margin: EdgeInsets.symmetric(vertical: 8.h),
            child: Row(
              children: [
                SvgPicture.asset(AppAssets.cross),
                WidgetSpacer(
                  width: 20.w,
                ),
                Text(
                  AppTexts.location,
                  style: AppTextStyle.headingH6,
                )
              ],
            ),
          ),
        ),
        WidgetSpacer(
          height: 12.h,
        ),
        CommonTextFieldNewWithLabel(
            outerLabelText: AppTexts.state,
            isRequired: false,
            hintText: "e.g. Kansas",
            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            onSaved: (value) {},
            validator: (value) {
              return null;
            },
            onChanged: (value) {},
            filled: false),
        WidgetSpacer(
          height: 16.h,
        ),
        CommonTextFieldNewWithLabel(
            outerLabelText: AppTexts.city,
            isRequired: false,
            hintText: "e.g. Lawrence",
            contentPadding: EdgeInsets.symmetric(horizontal: 12.w, vertical: 12.h),
            onSaved: (value) {},
            validator: (value) {
              return null;
            },
            onChanged: (value) {},
            filled: false),
        WidgetSpacer(
          height: 16.h,
        ),
        SizedBox(
          width: double.infinity,
          child: MainButton(
            title: AppTexts.apply,
            isActive: false,
            textColor: AppColors.generalOnDisabled,
            onTap: () {
              //Get.toNamed(routeHomeBallotResult);
            },
          ),
        ),
      ],
    );
  }
}
