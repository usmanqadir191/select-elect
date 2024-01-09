import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class TableRowTile extends StatelessWidget {
  final String heading;
  final String? value;
  final Widget? valueWidget;
  final TextStyle? style;
  final bool? showBadge;
  final Color? badgeColor;
  final String? badgeText;

  const TableRowTile({
    super.key,
    this.value,
    required this.heading,
    this.valueWidget,
    this.style,
    this.showBadge = false,
    this.badgeColor,
    this.badgeText,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  "$heading ",
                  style: AppTextStyle.bodyNormalRegular
                      .copyWith(color: AppColors.generalSecondary),
                ),
              ),
              if (showBadge == true)
                Container(
                  margin: EdgeInsets.only(left: 4.w),
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  decoration: BoxDecoration(
                      color: badgeColor ?? AppColors.statesSuccess500,
                      borderRadius: BorderRadius.circular(40.r)),
                  child: Text(
                    badgeText ?? "Success",
                    style: AppTextStyle.captionMedium
                        .copyWith(color: AppColors.white),
                  ),
                )
            ],
          ),
          value != null
              ? Text(value ?? "",
                  style: style ??
                      AppTextStyle.bodySmallRegular
                          .copyWith(color: AppColors.generalPrimary))
              : valueWidget ?? const SizedBox(),
        ],
      ),
    );
  }
}
