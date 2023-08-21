import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class NotificationReportDetail extends StatelessWidget {
  const NotificationReportDetail({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              AppTexts.yourProfileWasReported,
              style: AppTextStyle.headingsH5,
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            Text(
              "After gathering reports and analyzing them, we've concluded that you are providing false information. In the light of our Terms & Conditions, we have decided to temporarily deactive your account. You can appeal against this decision within 7 days.\n\n"
              "Thank you for your understanding",
              style: AppTextStyle.bodyNormalRegular
                  .copyWith(color: AppColors.generalSecondary),
            ),
            WidgetSpacer(
              height: 24.h,
            ),
            SizedBox(
              width: double.infinity,
              child: MainButton(
                title: AppTexts.sendAppeal,
                isActive: true,
                textColor: AppColors.white,
                onTap: () {
                  Get.toNamed(routeNotificationSendAppeal);
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
