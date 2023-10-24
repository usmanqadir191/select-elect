import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class JobBoardHomeDrawer extends StatelessWidget {
  const JobBoardHomeDrawer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          WidgetSpacer(
            height: 60.h,
          ),
          Text(
            AppTexts.filter,
            style: AppTextStyle.headingH6.copyWith(fontSize: 20.sp),
          ),
          WidgetSpacer(
            height: 24.h,
          ),
        ],
      ),
    );
  }
}
