import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class BusinessSearchShimmer extends StatelessWidget {
  const BusinessSearchShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
                border: Border.all(color: AppColors.generalTertiary),
                borderRadius: BorderRadius.circular(8.r)),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Container(
                      decoration:
                          const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                      height: 43.h,
                      width: 43.h,
                    ),
                    WidgetSpacer(
                      width: 12.w,
                    ),
                    Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            color: AppColors.white,
                          ),
                          height: 16.h,
                          width: 200.w,
                        ),
                        WidgetSpacer(
                          height: 4.h,
                        ),
                        Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(8.r),
                            color: AppColors.white,
                          ),
                          height: 16.h,
                          width: 120.w,
                        ),
                      ],
                    )
                  ],
                ),
                WidgetSpacer(
                  height: 16.h,
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: AppColors.white,
                  ),
                  height: 16.h,
                  width: 320.w,
                ),
                WidgetSpacer(
                  height: 4.h,
                ),
                Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8.r),
                    color: AppColors.white,
                  ),
                  height: 16.h,
                  width: 250.w,
                ),
              ],
            ),
          )),
    );
  }
}

class BusinessSearchShimmerListing extends StatelessWidget {
  const BusinessSearchShimmerListing({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: 8,
      shrinkWrap: true,
      scrollDirection: Axis.vertical,
      padding: EdgeInsets.only(right: 16.w, left: 16.w),
      itemBuilder: (context, index) {
        return Container(
            margin: EdgeInsets.only(bottom: 16.h), child: const BusinessSearchShimmer());
      },
    );
  }
}
