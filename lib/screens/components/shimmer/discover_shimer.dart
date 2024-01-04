import 'package:flutter/material.dart';

import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class DiscoverTitleShimmer extends StatelessWidget {
  const DiscoverTitleShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: AppColors.white,
                ),
                height: 16.h,
                width: 200.w,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: AppColors.white,
                ),
                height: 16.h,
                width: 50.w,
              ),
            ],
          )),
    );
  }
}

class DiscoverShimmer extends StatelessWidget {
  const DiscoverShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            decoration: BoxDecoration(
                border: Border.all(color: AppColors.generalTertiary),
                borderRadius: BorderRadius.circular(8.r)),
            child: Column(
              children: [
                Container(
                  decoration: BoxDecoration(
                      color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                  height: 180.h,
                  width: 240.w,
                ),
                WidgetSpacer(
                  height: 8.h,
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
                      width: 190.w,
                    ),
                    WidgetSpacer(
                      height: 4.h,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: AppColors.white,
                      ),
                      height: 20.h,
                      width: 150.w,
                    ),
                    WidgetSpacer(
                      height: 4.h,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: AppColors.white,
                      ),
                      height: 20.h,
                      width: 100.w,
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                    Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(8.r),
                        color: AppColors.white,
                      ),
                      height: 42.h,
                      width: 208.w,
                    ),
                  ],
                )
              ],
            ),
          )),
    );
  }
}

class DiscoverListingShimmer extends StatelessWidget {
  const DiscoverListingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        const DiscoverTitleShimmer(),
        WidgetSpacer(
          height: 16.h,
        ),
        SizedBox(
          height: 320.h,
          width: Get.width,
          child: ListView.builder(
            itemCount: 4,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(right: 16.w, left: 16.w),
            itemBuilder: (context, index) {
              return const DiscoverShimmer();
            },
          ),
        ),
        WidgetSpacer(
          height: 16.h,
        ),
        const DiscoverTitleShimmer(),
        WidgetSpacer(
          height: 16.h,
        ),
        SizedBox(
          height: 320.h,
          width: Get.width,
          child: ListView.builder(
            itemCount: 4,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(right: 16.w, left: 16.w),
            itemBuilder: (context, index) {
              return const DiscoverShimmer();
            },
          ),
        ),
        const DiscoverTitleShimmer(),
        WidgetSpacer(
          height: 16.h,
        ),
        SizedBox(
          height: 320.h,
          width: Get.width,
          child: ListView.builder(
            itemCount: 4,
            shrinkWrap: true,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.only(right: 16.w, left: 16.w),
            itemBuilder: (context, index) {
              return const DiscoverShimmer();
            },
          ),
        )
      ],
    );
  }
}
