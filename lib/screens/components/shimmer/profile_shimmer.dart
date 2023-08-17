import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class ProfileShimmer extends StatelessWidget {
  const ProfileShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      child: Shimmer.fromColors(
        baseColor: Colors.grey.shade300,
        highlightColor: Colors.grey.shade100,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Stack(
              alignment: Alignment.center,
              children: [
                Container(
                  margin: EdgeInsets.only(bottom: 40.h),
                  width: double.infinity,
                  height: 160.h,
                  color: AppColors.white,
                ),
                Positioned(
                  bottom: 0,
                  child: Container(
                    width: 90.h,
                    height: 90.h,
                    decoration: const BoxDecoration(
                      color: AppColors.white,
                      shape: BoxShape.circle,
                    ),
                  ),
                ),
              ],
            ),
            WidgetSpacer(
              height: 8.h,
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w),
              child: Column(children: [
                Center(
                  child: Container(
                    width: 240.w,
                    height: 16.h,
                    color: AppColors.white,
                  ),
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                Center(
                  child: Container(
                    width: 320.w,
                    height: 32.h,
                    color: AppColors.white,
                  ),
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                Center(
                  child: Container(
                    width: 330.w,
                    height: 24.h,
                    color: AppColors.white,
                  ),
                ),
                WidgetSpacer(
                  height: 12.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Container(
                      width: 100.w,
                      height: 56.h,
                      color: AppColors.white,
                    ),
                    Container(
                      width: 100.w,
                      height: 56.h,
                      color: AppColors.white,
                    ),
                    Container(
                      width: 100.w,
                      height: 56.h,
                      color: AppColors.white,
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 12.h,
                ),
                Container(
                  width: 368.w,
                  height: 40.h,
                  color: AppColors.white,
                ),
                WidgetSpacer(
                  height: 12.h,
                ),
                Row(
                  children: [
                    Container(
                      width: 165.w,
                      height: 52.h,
                      color: AppColors.white,
                    ),
                    WidgetSpacer(
                      width: 10.w,
                    ),
                    Container(
                      width: 180.w,
                      height: 52.h,
                      color: AppColors.white,
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Container(
                  width: 350.w,
                  height: 28.h,
                  color: AppColors.white,
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                Container(
                  width: 380.w,
                  height: 80.h,
                  color: AppColors.white,
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Container(
                  width: 350.w,
                  height: 28.h,
                  color: AppColors.white,
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                Container(
                  width: 390.w,
                  height: 30.h,
                  color: AppColors.white,
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                Container(
                  width: 390.w,
                  height: 30.h,
                  color: AppColors.white,
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                Container(
                  width: 390.w,
                  height: 30.h,
                  color: AppColors.white,
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                Row(
                  children: [
                    Container(
                      width: 40.w,
                      height: 40.h,
                      decoration:
                          BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                    ),
                    WidgetSpacer(
                      width: 10.w,
                    ),
                    Container(
                      width: 40.w,
                      height: 40.h,
                      decoration:
                          BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                    ),
                    WidgetSpacer(
                      width: 10.w,
                    ),
                    Container(
                      width: 40.w,
                      height: 40.h,
                      decoration:
                          BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
              ]),
            )
          ],
        ),
      ),
    );
  }
}
