import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';
import 'package:shimmer/shimmer.dart';

class ProfileShimmer extends StatelessWidget {
  final bool? showDataNotFound;
  final String? title;
  final String? detail;

  const ProfileShimmer(
      {super.key, this.showDataNotFound = false, this.title, this.detail});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        SizedBox(
          height: Get.height,
          child: SingleChildScrollView(
            child: Shimmer.fromColors(
              baseColor: Colors.grey.shade200,
              highlightColor: Colors.grey.shade50,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      Container(
                        margin: EdgeInsets.only(bottom: 40.h),
                        width: double.infinity,
                        height: 160.h,
                        color: AppColors.white,
                      ),
                      Positioned(
                        bottom: 0,
                        child: Container(
                          width: 90.h,
                          height: 90.h,
                          decoration: const BoxDecoration(
                            color: AppColors.primary,
                            shape: BoxShape.circle,
                          ),
                        ),
                      ),
                    ],
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Column(children: [
                      Center(
                        child: Container(
                          width: 240.w,
                          height: 16.h,
                          color: AppColors.white,
                        ),
                      ),
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      Center(
                        child: Container(
                          width: 320.w,
                          height: 32.h,
                          color: AppColors.white,
                        ),
                      ),
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      Center(
                        child: Container(
                          width: 330.w,
                          height: 24.h,
                          color: AppColors.white,
                        ),
                      ),
                      WidgetSpacer(
                        height: 12.h,
                      ),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            width: 100.w,
                            height: 56.h,
                            color: AppColors.white,
                          ),
                          Container(
                            width: 100.w,
                            height: 56.h,
                            color: AppColors.white,
                          ),
                          Container(
                            width: 100.w,
                            height: 56.h,
                            color: AppColors.white,
                          ),
                        ],
                      ),
                      WidgetSpacer(
                        height: 12.h,
                      ),
                      Container(
                        width: 368.w,
                        height: 40.h,
                        color: AppColors.white,
                      ),
                      WidgetSpacer(
                        height: 12.h,
                      ),
                      Row(
                        children: [
                          Container(
                            width: 165.w,
                            height: 52.h,
                            color: AppColors.white,
                          ),
                          WidgetSpacer(
                            width: 10.w,
                          ),
                          Container(
                            width: 180.w,
                            height: 52.h,
                            color: AppColors.white,
                          ),
                        ],
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      Container(
                        width: 350.w,
                        height: 28.h,
                        color: AppColors.white,
                      ),
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      Container(
                        width: 380.w,
                        height: 80.h,
                        color: AppColors.white,
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      Container(
                        width: 350.w,
                        height: 28.h,
                        color: AppColors.white,
                      ),
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      Container(
                        width: 390.w,
                        height: 30.h,
                        color: AppColors.white,
                      ),
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      Container(
                        width: 390.w,
                        height: 30.h,
                        color: AppColors.white,
                      ),
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      Container(
                        width: 390.w,
                        height: 30.h,
                        color: AppColors.white,
                      ),
                      WidgetSpacer(
                        height: 8.h,
                      ),
                      Row(
                        children: [
                          Container(
                            width: 40.w,
                            height: 40.h,
                            decoration: const BoxDecoration(
                                color: AppColors.white, shape: BoxShape.circle),
                          ),
                          WidgetSpacer(
                            width: 10.w,
                          ),
                          Container(
                            width: 40.w,
                            height: 40.h,
                            decoration: const BoxDecoration(
                                color: AppColors.white, shape: BoxShape.circle),
                          ),
                          WidgetSpacer(
                            width: 10.w,
                          ),
                          Container(
                            width: 40.w,
                            height: 40.h,
                            decoration: const BoxDecoration(
                                color: AppColors.white, shape: BoxShape.circle),
                          ),
                        ],
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                    ]),
                  )
                ],
              ),
            ),
          ),
        ),
        if (showDataNotFound == true)
          Align(
            alignment: Alignment.center,
            child: NoPoliticianExist(
              title: title ?? AppTexts.notFound,
              subTitle: detail ?? AppTexts.detailNotFound,
            ),
          )
      ],
    );
  }
}
