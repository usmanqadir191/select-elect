import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class NoDataFound extends StatelessWidget {
  final String title;
  final String? subTitle;
  final double? titleSize;
  final bool? showRefreshButton;
  final Function()? refreshOnTap;

  const NoDataFound({
    Key? key,
    required this.title,
    this.subTitle,
    this.titleSize,
    this.showRefreshButton,
    this.refreshOnTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 12.w),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            title,
            style: AppTextStyle.headingsH5.copyWith(fontSize: titleSize ?? 16.sp, height: 1.6),
            textAlign: TextAlign.center,
          ),
          if (subTitle != null)
            Text(
              subTitle ?? "",
              style: AppTextStyle.bodySmallRegular
                  .copyWith(fontSize: 14.sp, color: AppColors.generalSecondary),
              textAlign: TextAlign.center,
            ),
          if (showRefreshButton == true)
            const WidgetSpacer(
              height: 16,
            ),
          if (showRefreshButton == true)
            SizedBox(
              width: 100.w,
              child: MainButton(
                title: "Refresh",
                isActive: true,
                onTap: refreshOnTap,
              ),
            ),
        ],
      ),
    );
  }
}
