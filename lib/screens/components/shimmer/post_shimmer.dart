import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class PostShimmers extends StatelessWidget {
  const PostShimmers({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.white,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                children: [
                  Container(
                    decoration: const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                    height: 40.h,
                    width: 40.h,
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Container(
                        decoration: BoxDecoration(
                            color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                        height: 20.h,
                        width: 160.w,
                      ),
                      WidgetSpacer(
                        height: 3.h,
                      ),
                      Container(
                        decoration: BoxDecoration(
                            color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                        height: 16.h,
                        width: 70.w,
                      )
                    ],
                  )
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Container(
                decoration:
                    BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                height: 16.h,
                width: 358.w,
              ),
              WidgetSpacer(
                height: 6.h,
              ),
              Container(
                decoration:
                    BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                height: 16.h,
                width: 280.w,
              ),
              WidgetSpacer(
                height: 12.h,
              ),
              Container(
                decoration:
                    BoxDecoration(color: AppColors.white, borderRadius: BorderRadius.circular(8.r)),
                height: 160.h,
                width: 358.w,
              ),
            ],
          )),
    );
  }
}

class NewsFeedListingShimmer extends StatelessWidget {
  final int totalCount;
  const NewsFeedListingShimmer({super.key, required this.totalCount});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: totalCount,
      shrinkWrap: true,
      itemBuilder: (context, index) {
        return const PostShimmers();
      },
    );
  }
}
