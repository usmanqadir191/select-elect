import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class ProductShimmer extends StatelessWidget {
  const ProductShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w),
      child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                decoration: BoxDecoration(
                    color: AppColors.white,
                    borderRadius: BorderRadius.circular(4.r)),
                height: 140.h,
                width: 173.w,
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.r),
                  color: AppColors.white,
                ),
                height: 32.h,
                width: 141.w,
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.r),
                  color: AppColors.white,
                ),
                height: 22.h,
                width: 80.w,
              ),
              WidgetSpacer(
                height: 12.h,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(4.r),
                  color: AppColors.white,
                ),
                height: 42.h,
                width: 173.w,
              ),
            ],
          )),
    );
  }
}

class ProductListingShimmer extends StatelessWidget {
  final int length;

  const ProductListingShimmer({super.key, required this.length});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
          itemCount: 4,
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 220.w,
              mainAxisExtent: 288.h,
              mainAxisSpacing: 12.h,
              crossAxisSpacing: 12.w),
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 70.h),
          itemBuilder: (context, index) {
            return const ProductShimmer();
          }),
    );
  }
}
