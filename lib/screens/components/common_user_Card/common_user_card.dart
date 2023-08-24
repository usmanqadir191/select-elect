import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonUserCard extends StatelessWidget {
  final String? partyName;
  final bool isPolitician;
  final String name;
  final String imageUrl;
  final String followers;
  final EdgeInsetsGeometry? margin;
  const CommonUserCard({
    super.key,
    required this.isPolitician,
    required this.name,
    required this.followers,
    required this.imageUrl,
    this.partyName,
    this.margin,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.generalTertiary),
          borderRadius: BorderRadius.circular(kBorderRadius8)),
      margin: margin ?? EdgeInsets.only(left: 16.w),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomCachedNetworkImage(
            imgUrl: imageUrl,
            height: 180.h,
            width: 240.w,
            errorImg: AppAssets.candidate,
            boxFit: BoxFit.cover,
            borderRadius: kBorderRadius8,
            imageBorder: BorderRadius.only(
              topLeft: Radius.circular(kBorderRadius8),
              topRight: Radius.circular(kBorderRadius8),
            ),
          ),
          Container(
            width: 208.w,
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                WidgetSpacer(
                  height: 16.h,
                ),
                if (isPolitician)
                  Text(
                    partyName ?? "",
                    style: AppTextStyle.captionBold
                        .copyWith(color: AppColors.primary),
                    maxLines: 1,
                  ),
                Text(
                  name,
                  style: AppTextStyle.bodyNormalBold
                      .copyWith(color: AppColors.generalPrimary),
                  maxLines: 1,
                ),
                Text(
                  "$followers followers",
                  style: AppTextStyle.bodySmallRegular
                      .copyWith(color: AppColors.generalSecondary),
                ),
              ],
            ),
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 12.w),
            child: MainButton(
              title: AppTexts.follow,
              isActive: true,
              padding: EdgeInsets.symmetric(horizontal: 80.w, vertical: 6.h),
              titleStyle: AppTextStyle.bodyNormalBold
                  .copyWith(fontSize: 16.sp, color: AppColors.background),
              onTap: () {
                //  Get.toNamed(routeHomeBallotResult);
              },
            ),
          ),
          WidgetSpacer(
            height: 8.h,
          ),
        ],
      ),
    );
  }
}
