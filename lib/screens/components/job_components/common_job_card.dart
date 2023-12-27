import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonJobCard extends StatelessWidget {
  final String title, cityState, field, salary, jobType;
  final double? width;
  final Function() applyOnTap;
  final String? userImage, userName;
  final bool? isPrivate;

  const CommonJobCard({
    super.key,
    required this.title,
    required this.cityState,
    required this.field,
    required this.salary,
    required this.jobType,
    required this.applyOnTap,
    this.width,
    this.userImage,
    this.userName,
    this.isPrivate = false,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(8.r),
        border: Border.all(color: AppColors.generalTertiary, width: 1),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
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
              if (isPrivate == false)
                MainButton(
                  title: AppTexts.apply,
                  isActive: true,
                  padding:
                      EdgeInsets.symmetric(horizontal: 12.w, vertical: 1.h),
                  titleStyle: AppTextStyle.bodyNormalBold
                      .copyWith(color: AppColors.background),
                  onTap: applyOnTap,
                ),
            ],
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Row(
            children: [
              Container(
                padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
                decoration: BoxDecoration(
                    color: AppColors.primary100,
                    borderRadius: BorderRadius.circular(400.r)),
                child: Text(
                  field,
                  style: AppTextStyle.captionMedium.copyWith(
                    color: AppColors.primary700,
                  ),
                ),
              ),
              WidgetSpacer(
                width: 4.w,
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
                decoration: BoxDecoration(
                    color: AppColors.secondary100,
                    borderRadius: BorderRadius.circular(400.r)),
                child: Text(
                  jobType,
                  style: AppTextStyle.captionMedium.copyWith(
                    color: AppColors.secondary,
                  ),
                ),
              ),
              WidgetSpacer(
                width: 4.w,
              ),
              Container(
                padding: EdgeInsets.symmetric(vertical: 4.h, horizontal: 8.w),
                decoration: BoxDecoration(
                    color: AppColors.statesSuccess100,
                    borderRadius: BorderRadius.circular(400.r)),
                child: Text(
                  salary,
                  style: AppTextStyle.captionMedium.copyWith(
                    color: AppColors.statesSuccess500,
                  ),
                ),
              )
            ],
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Row(
            children: [
              ClipOval(
                child: CommonCacheNetworkLetter(
                  imgUrl: userImage!.contains("http")
                      ? userImage
                      : addBaseUrlToImagePath(userImage),
                  width: 24.h,
                  height: 24.h,
                  errorImg: splitFullNameToFirstAndLastName(userName ?? ""),
                  errorImageSize: 9.sp,
                  isPending: false,
                ),
              ),
              WidgetSpacer(
                width: 16.w,
              ),
              Expanded(
                //width: 200,
                child: Text(
                  userName ?? "",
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
