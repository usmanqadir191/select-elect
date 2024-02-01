import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:shimmer/shimmer.dart';

class MemberInviteShimmer extends StatelessWidget {
  const MemberInviteShimmer({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 8.w),
      child: Shimmer.fromColors(
          baseColor: Colors.grey.shade300,
          highlightColor: Colors.grey.shade100,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              WidgetSpacer(
                height: 4.w,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 320.w,
              ),
              WidgetSpacer(
                height: 4.w,
              ),
              Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8.r),
                  color: AppColors.white,
                ),
                height: 20.h,
                width: 250.w,
              ),
              WidgetSpacer(
                height: 32.h,
              ),
              Container(
                padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.generalTertiary),
                    borderRadius: BorderRadius.circular(8.r)),
                child: Center(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      Container(
                        decoration:
                            const BoxDecoration(color: AppColors.white, shape: BoxShape.circle),
                        height: 100.h,
                        width: 100.h,
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: AppColors.white,
                        ),
                        height: 20.h,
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
                        height: 20.h,
                        width: 150.w,
                      ),
                      WidgetSpacer(
                        height: 6.h,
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
                              height: 50.h,
                              //width: 150.w,
                            ),
                          ),
                          WidgetSpacer(
                            width: 8.w,
                          ),
                          Expanded(
                            child: Container(
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(8.r),
                                color: AppColors.white,
                              ),
                              height: 50.h,
                              // width: 150.w,
                            ),
                          ),
                        ],
                      ),
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(8.r),
                          color: AppColors.white,
                        ),
                        height: 50.h,
                        width: 340.w,
                      ),
                    ],
                  ),
                ),
              ),
              WidgetSpacer(
                height: 16.h,
              ),
            ],
          )),
    );
  }
}
