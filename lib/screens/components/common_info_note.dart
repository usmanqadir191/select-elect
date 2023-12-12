import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonInfoNote extends StatelessWidget {
  final String? title;
  final String? imagePath;
  final String? description;
  final Widget? trailing;
  final Function()? onTap;
  final Color? backgroundColor;
  final bool? isHavingMargin;

  const CommonInfoNote(
      {super.key,
      this.title,
      this.trailing,
      this.onTap,
      this.description,
      this.imagePath,
      this.backgroundColor,
      this.isHavingMargin = false});

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          margin: EdgeInsets.symmetric(
              horizontal: isHavingMargin! ? 16.h : 0,
              vertical: isHavingMargin! ? 8.h : 0),
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
          decoration: BoxDecoration(
              color: backgroundColor ?? AppColors.primary100,
              borderRadius: BorderRadius.circular(8)),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            mainAxisSize: MainAxisSize.min,
            children: [
              Expanded(
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    if (imagePath != null) SvgPicture.asset(imagePath!),
                    Expanded(
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 12.w),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          mainAxisAlignment: MainAxisAlignment.start,
                          children: [
                            if (title != null)
                              Text(
                                title!,
                                style: AppTextStyle.bodyNormalBold.copyWith(
                                    fontSize: 16.sp, color: AppColors.primary),
                                maxLines: 2,
                              ),
                            WidgetSpacer(
                              height: 1.h,
                            ),
                            if (description != null)
                              Text(
                                description!,
                                style: AppTextStyle.bodySmallRegular.copyWith(
                                    fontSize: 14.sp,
                                    color: AppColors.generalPrimary),
                                maxLines: 5,
                              )
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
              if (trailing != null)
                GestureDetector(onTap: onTap, child: trailing!)
            ],
          ),
        ),
      ],
    );
  }
}
