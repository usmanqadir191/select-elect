import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class EventShimmer extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  const EventShimmer({super.key, this.padding});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: 300.w,
      padding: padding ?? EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            width: 300.w,
            decoration: BoxDecoration(
                border: Border.all(color: AppColors.generalTertiary),
                borderRadius: BorderRadius.circular(8.r)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 6.h,
                ),
                Center(
                  child: Container(
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(8.r),
                      color: AppColors.white,
                    ),
                    height: 180.h,
                    width: 340.w,
                  ),
                ),
                WidgetSpacer(
                  height: 24.h,
                ),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.w),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                          color: AppColors.white,
                        ),
                        height: 20.h,
                        width: 298.w,
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                          color: AppColors.white,
                        ),
                        height: 20.h,
                        width: 258.w,
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                          color: AppColors.white,
                        ),
                        height: 20.h,
                        width: 200.w,
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      Row(
                        children: [
                          Container(
                            decoration: const BoxDecoration(
                              shape: BoxShape.circle,
                              color: AppColors.white,
                            ),
                            height: 25.h,
                            width: 24.w,
                          ),
                          WidgetSpacer(
                            width: 16.w,
                          ),
                          Container(
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(4.r),
                              color: AppColors.white,
                            ),
                            height: 20.h,
                            width: 200.w,
                          ),
                        ],
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(4.r),
                          color: AppColors.white,
                        ),
                        height: 40.h,
                        width: 340.w,
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                    ],
                  ),
                )
              ],
            ),
          )),
    );
  }
}

class EventListingShimmer extends StatelessWidget {
  final EdgeInsetsGeometry? padding;
  const EventListingShimmer({super.key, this.padding});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 3,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return EventShimmer(
          padding: padding,
        );
      },
    );
  }
}
