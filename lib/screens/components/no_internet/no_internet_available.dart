import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class NoInternetAvailable extends StatelessWidget {
  const NoInternetAvailable({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgDisplayComponent(
              iconPath: AppAssets.noInternetSvg,
              height: 300.h,
              width: double.infinity,
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            Text(
              AppTexts.noInternet,
              style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp, height: 1.9),
              textAlign: TextAlign.center,
            ),
            Text(
              AppTexts.youAreNotConnectedToInternet,
              style: AppTextStyle.bodySmallRegular.copyWith(fontSize: 14.sp, height: 1.6),
              textAlign: TextAlign.center,
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            SizedBox(
              width: 100.w,
              child: MainButton(
                  onTap: () {
                    Get.offAllNamed(routeSplash);
                  },
                  padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 10.h),
                  isActive: true,
                  title: AppTexts.refresh),
            )
          ],
        ),
      ),
    );
  }
}
