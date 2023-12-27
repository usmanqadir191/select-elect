import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class PoliticianCompareListingShimmer extends StatelessWidget {
  final int length;

  const PoliticianCompareListingShimmer({super.key, required this.length});

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: GridView.builder(
          itemCount: length,
          gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
              maxCrossAxisExtent: 210.w,
              mainAxisExtent: 225.h,
              mainAxisSpacing: 12.h,
              crossAxisSpacing: 12.w),
          physics: const NeverScrollableScrollPhysics(),
          shrinkWrap: true,
          padding: EdgeInsets.only(left: 16.w, right: 16.w, bottom: 70.h),
          itemBuilder: (context, index) {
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
                            color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                        height: 220.h,
                        width: 167.w,
                      ),
                    ],
                  )),
            );
          }),
    );
  }
}
