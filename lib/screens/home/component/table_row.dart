import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class TableRowTile extends StatelessWidget {
  final String heading;
  final String? value;
  final Widget? valueWidget;
  final TextStyle? style;
  const TableRowTile({
    super.key,
    this.value,
    required this.heading,
    this.valueWidget,
    this.style,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            heading,
            style: AppTextStyle.bodyNormalRegular
                .copyWith(fontSize: 16.sp, color: AppColors.generalSecondary),
          ),
          value != null
              ? Text(
                  value ?? "",
                  style: style ??
                      AppTextStyle.bodySmallBold.copyWith(
                        fontSize: 14.sp,
                      ),
                )
              : valueWidget ?? SizedBox(),
        ],
      ),
    );
  }
}
