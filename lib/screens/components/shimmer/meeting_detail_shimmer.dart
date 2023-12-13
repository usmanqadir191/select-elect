import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class MeetingDetailShimmer extends StatelessWidget {
  const MeetingDetailShimmer({super.key});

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
                height: 40.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(2.r),
                  color: AppColors.white,
                ),
                height: 40.h,
                width: 358.w,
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
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: AppColors.white,
                      ),
                      height: 140.h,
                      width: 175.w,
                    ),
                  ),
                  WidgetSpacer(
                    width: 6.w,
                  ),
                  Expanded(
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: AppColors.white,
                      ),
                      height: 140.h,
                      width: 175.w,
                    ),
                  )
                ],
              )
            ],
          )),
    );
  }
}
