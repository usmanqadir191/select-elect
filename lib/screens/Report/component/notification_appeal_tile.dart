import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class NotificationAppealTile extends StatelessWidget {
  final bool? showButton;
  final String heading, details, date;

  const NotificationAppealTile(
      {super.key,
      this.showButton,
      required this.heading,
      required this.details,
      required this.date});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.only(bottom: 24.h, top: 24.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            date,
            style: AppTextStyle.bodySmallRegular,
          ),
          Text(
            heading,
            style: AppTextStyle.headingsH5,
          ),
          WidgetSpacer(
            height: 8.h,
          ),
          Text(
            details,
            style: AppTextStyle.bodyNormalRegular,
          ),
          if (showButton == true)
            Container(
              margin: EdgeInsets.only(top: 16.h),
              width: double.infinity,
              child: MainButton(
                title: AppTexts.sendAppeal,
                isActive: true,
                textColor: AppColors.white,
                onTap: () {
                  //Get.toNamed(routeReportSuccess);
                },
              ),
            ),
        ],
      ),
    );
  }
}
