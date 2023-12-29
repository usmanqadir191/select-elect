import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class ListingShimmer extends StatelessWidget {
  const ListingShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w),
      child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Row(
                children: [
                  Container(
                    height: 50.w,
                    width: 50.w,
                    decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        height: 26.h,
                        width: 230.w,
                      ),
                      WidgetSpacer(
                        height: 5.h,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          color: AppColors.white,
                          borderRadius: BorderRadius.circular(4.r),
                        ),
                        height: 22.h,
                        width: 180.w,
                      ),
                    ],
                  ),
                ],
              ),
            ],
          )),
    );
  }
}
