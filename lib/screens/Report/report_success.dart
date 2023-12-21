import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ReportSuccess extends StatelessWidget {
  const ReportSuccess({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Center(
            child: SvgDisplayComponent(
              iconPath: AppAssets.applicationSubmitted,
              height: 300.h,
              width: double.infinity,
            ),
          ),
          WidgetSpacer(
            height: 24.h,
          ),
          Center(
            child: Text(
              AppTexts.reportSubmitted,
              style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp, height: 1.9),
              textAlign: TextAlign.center,
            ),
          ),
          Center(
            child: Text(
              AppTexts.reportSuccessfullySubmitted,
              style: AppTextStyle.bodySmallRegular,
              textAlign: TextAlign.center,
            ),
          ),
          WidgetSpacer(
            height: 24.h,
          ),
          SizedBox(
            width: 100.w,
            child: MainButton(
              title: AppTexts.goBack,
              isActive: true,
              textColor: AppColors.white,
              onTap: () {
                Get.back();
                Get.back();
              },
            ),
          ),
        ],
      ),
    );
  }
}
