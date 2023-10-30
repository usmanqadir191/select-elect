import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/adapters.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:shimmer/shimmer.dart';

class JobShimmers extends StatelessWidget {
  const JobShimmers({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 2.w),
      child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8.r),
              color: AppColors.white,
            ),
            height: 144.h,
            width: 358.w,
          )),
    );
  }
}

class JobListViewShimmer extends StatelessWidget {
  final int? totalItems;

  const JobListViewShimmer({super.key, this.totalItems = 4});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      shrinkWrap: true,
      itemCount: totalItems!,
      itemBuilder: (context, index) {
        return Padding(
          padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
          child: const JobShimmers(),
        );
      },
    );
  }
}
