import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class AddMoreWidget extends StatelessWidget {
  final Function()? onPressed;
  final String? title;
  final EdgeInsetsGeometry? padding;

  const AddMoreWidget({Key? key, this.onPressed, this.title, this.padding})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onPressed,
      child: Padding(
        padding: padding ?? EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.start,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            SvgDisplayComponent(
              iconPath: AppAssets.add,
              height: 16.h,
              width: 16.w,
              color: AppColors.primary,
            ),
            WidgetSpacer(
              width: 8.w,
            ),
            Text(
              title!,
              style: AppTextStyle.bodySmallBold
                  .copyWith(fontSize: 14.sp, color: AppColors.primary),
            )
          ],
        ),
      ),
    );
  }
}
