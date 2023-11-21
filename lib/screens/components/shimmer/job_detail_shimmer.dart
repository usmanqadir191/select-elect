import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class JobDetailShimmer extends StatelessWidget {
  const JobDetailShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetSpacer(
                height: 16.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 32.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 24.h,
                width: 245.w,
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.r),
                      color: AppColors.white,
                    ),
                    height: 24.h,
                    width: 71.w,
                  ),
                  WidgetSpacer(
                    width: 6.h,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.r),
                      color: AppColors.white,
                    ),
                    height: 24.h,
                    width: 71.w,
                  ),
                  WidgetSpacer(
                    width: 6.h,
                  ),
                  Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(2.r),
                      color: AppColors.white,
                    ),
                    height: 24.h,
                    width: 71.w,
                  ),
                ],
              ),
              // WidgetSpacer(
              //   height: 16.h,
              // ),
              // Row(
              //   children: [
              //     Container(
              //       decoration: const BoxDecoration(
              //         shape: BoxShape.circle,
              //         color: AppColors.white,
              //       ),
              //       height: 24.h,
              //       width: 24.h,
              //     ),
              //     WidgetSpacer(
              //       width: 6.h,
              //     ),
              //     Container(
              //       decoration: BoxDecoration(
              //         borderRadius: BorderRadius.circular(2.r),
              //         color: AppColors.white,
              //       ),
              //       height: 24.h,
              //       width: 200.w,
              //     ),
              //   ],
              // ),
              WidgetSpacer(
                height: 24.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 200.w,
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 50.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 28.h,
                width: 250.w,
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 6.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 6.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 6.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 6.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 6.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 6.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 6.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 6.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 6.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 358.w,
              ),
            ],
          )),
    );
  }
}
