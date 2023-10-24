import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonJobAppliedCard extends StatelessWidget {
  final String title, cityState, status;
  final Function() applyOnTap;
  const CommonJobAppliedCard(
      {super.key,
      required this.title,
      required this.cityState,
      required this.applyOnTap,
      required this.status});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.generalTertiary, width: 1),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: AppTextStyle.bodyNormalBold,
                  ),
                  Text(
                    cityState,
                    style: AppTextStyle.captionRegular.copyWith(
                      color: AppColors.generalSecondary,
                    ),
                  ),
                ],
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
                decoration: BoxDecoration(
                    color: AppColors.stateWarning500,
                    borderRadius: BorderRadius.circular(400.r)),
                child: Text(
                  status,
                  style: AppTextStyle.captionMedium.copyWith(
                    color: AppColors.white,
                  ),
                ),
              ),
            ],
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Row(
            children: [
              ClipOval(
                child: CommonCacheNetworkLetter(
                  imgUrl:
                      "https://plus.unsplash.com/premium_photo-1664474619075-644dd191935f?auto=format&fit=crop&q=80&w=2938&ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D",
                  width: 24.h,
                  height: 24.h,
                  errorImg: splitFullNameToFirstAndLastName("Job" ?? ""),
                  isPending: false,
                ),
              ),
              WidgetSpacer(
                width: 16.w,
              ),
              Expanded(
                child: Text(
                  "Poster name",
                  style: AppTextStyle.bodyNormalMedium,
                ),
              ),
            ],
          )
        ],
      ),
    );
  }
}
