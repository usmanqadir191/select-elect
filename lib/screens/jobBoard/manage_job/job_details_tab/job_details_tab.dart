import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class JobDetailTab extends StatelessWidget {
  const JobDetailTab({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "Marketing Specialist",
                style: AppTextStyle.headingsH5,
              ),
              Text(
                "Lawrence, Kansas · 23m",
                style: AppTextStyle.bodySmallRegular.copyWith(
                  color: AppColors.generalSecondary,
                ),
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
                      "Marketing",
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
                      "Full Time",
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
                      "\$50k-\$70k/year",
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
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              Text(
                "Expires at 20 Dec, 2023",
                style: AppTextStyle.bodySmallRegular.copyWith(
                  color: AppColors.generalSecondary,
                ),
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              // SizedBox(
              //   width: double.infinity,
              //   child: MainButton(
              //     title: AppTexts.edit,
              //     isActive: true,
              //     padding: EdgeInsets.symmetric(vertical: 10.h),
              //     titleStyle: AppTextStyle.bodyNormalBold
              //         .copyWith(fontSize: 16.sp, color: AppColors.background),
              //     onTap: () {},
              //   ),
              // ),
              MainButtonWithIcon(
                onTap: () {},
                title: AppTexts.editJob,
                iconPath: AppAssets.editSvg,
                isOutlined: true,
                isActive: true,
                isBefore: true,
                iconHeight: 15.94.h,
                iconWidth: 15.94.w,
                mainAxisAlignment: MainAxisAlignment.center,
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              Text(
                AppTexts.aboutJob,
                style: AppTextStyle.headingH6,
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              Text(
                "We are looking for a creative and enthusiastic marketing specialist to join our team. You will be responsible for planning, executing, and evaluating marketing campaigns across various channels, such as social media, email, web, and print. You will also collaborate with other departments and external partners to ensure brand consistency and customer satisfaction.",
                style: AppTextStyle.bodyNormalRegular
                    .copyWith(color: AppColors.generalSecondary),
              ),
              WidgetSpacer(
                height: 24.h,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
