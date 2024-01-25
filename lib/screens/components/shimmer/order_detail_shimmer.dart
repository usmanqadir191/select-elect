import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/divider/common_divider.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class OrderDetailShimmers extends StatelessWidget {
  const OrderDetailShimmers({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.symmetric(horizontal: 0.w, vertical: 12.h),
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 16.h,
              width: 160.w,
            ),
            WidgetSpacer(height: 6.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 18.h,
              width: 340.w,
            ),
            WidgetSpacer(height: 12.h),
            const CommonDivider(),
            WidgetSpacer(height: 12.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 16.h,
              width: 160.w,
            ),
            WidgetSpacer(height: 6.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 18.h,
              width: 340.w,
            ),
            WidgetSpacer(height: 12.h),
            const CommonDivider(),
            WidgetSpacer(height: 12.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 16.h,
              width: 160.w,
            ),
            WidgetSpacer(height: 6.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 18.h,
              width: 340.w,
            ),
            WidgetSpacer(height: 12.h),
            const CommonDivider(),
            WidgetSpacer(height: 12.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 16.h,
              width: 160.w,
            ),
            WidgetSpacer(height: 6.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 18.h,
              width: 340.w,
            ),
            WidgetSpacer(height: 12.h),
            const CommonDivider(),
            WidgetSpacer(height: 12.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 16.h,
              width: 160.w,
            ),
            WidgetSpacer(height: 6.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 18.h,
              width: 340.w,
            ),
            WidgetSpacer(height: 4.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 18.h,
              width: 340.w,
            ),
            WidgetSpacer(height: 4.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 18.h,
              width: 340.w,
            ),
            WidgetSpacer(height: 24.h),
            Container(
              decoration:
                  BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
              height: 18.h,
              width: 200.w,
            ),
            WidgetSpacer(height: 16.h),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                  height: 80.h,
                  width: 80.w,
                ),
                WidgetSpacer(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 200.w,
                    ),
                    WidgetSpacer(height: 4.h),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 160.w,
                    ),
                    WidgetSpacer(height: 4.h),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 150.w,
                    ),
                  ],
                )
              ],
            ),
            WidgetSpacer(height: 16.h),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                  height: 80.h,
                  width: 80.w,
                ),
                WidgetSpacer(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 200.w,
                    ),
                    WidgetSpacer(height: 4.h),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 160.w,
                    ),
                    WidgetSpacer(height: 4.h),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 150.w,
                    ),
                  ],
                )
              ],
            ),
            WidgetSpacer(height: 16.h),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                  height: 80.h,
                  width: 80.w,
                ),
                WidgetSpacer(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 200.w,
                    ),
                    WidgetSpacer(height: 4.h),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 160.w,
                    ),
                    WidgetSpacer(height: 4.h),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 150.w,
                    ),
                  ],
                )
              ],
            ),
            WidgetSpacer(height: 16.h),
            Row(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                  height: 80.h,
                  width: 80.w,
                ),
                WidgetSpacer(width: 12.w),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 200.w,
                    ),
                    WidgetSpacer(height: 4.h),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 160.w,
                    ),
                    WidgetSpacer(height: 4.h),
                    Container(
                      decoration: BoxDecoration(
                          color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                      height: 18.h,
                      width: 150.w,
                    ),
                  ],
                )
              ],
            )
          ],
        ),
      ),
    );
  }
}
