import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class AccountBlocked extends StatelessWidget {
  const AccountBlocked({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            SvgPicture.asset(AppAssets.blockAccess),
            WidgetSpacer(
              height: 24.h,
            ),
            Center(
              child: Text(
                AppTexts.temporarilyBlock,
                style: AppTextStyle.headingsH5,
              ),
            ),
            WidgetSpacer(
              height: 4.h,
            ),
            Center(
              child: Text(
                AppTexts.thisProfileHasBeenBlock,
                style: AppTextStyle.bodySmallRegular
                    .copyWith(color: AppColors.generalSecondary),
                textAlign: TextAlign.center,
              ),
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(
                  width: 100.w,
                  child: MainButton(
                    title: AppTexts.goBack,
                    isActive: true,
                    textColor: AppColors.generalPrimary,
                    isOutlined: true,
                    onTap: () {
                      //Get.toNamed(routeReportSuccess);
                    },
                  ),
                ),
                WidgetSpacer(
                  width: 16.w,
                ),
                SizedBox(
                  width: 100.w,
                  child: MainButton(
                    title: AppTexts.appeal,
                    isActive: true,
                    textColor: AppColors.white,
                    onTap: () {
                      //Get.toNamed(routeReportSuccess);
                    },
                  ),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
}
