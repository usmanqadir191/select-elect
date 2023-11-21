import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class PoliticianDrawer extends StatelessWidget {
  const PoliticianDrawer({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return PopupMenuButton(
        color: AppColors.white,
        padding: EdgeInsets.zero,
        position: PopupMenuPosition.under,
        constraints: BoxConstraints.expand(width: Get.width, height: 220),
        offset: Offset.zero,
        elevation: 10,
        icon: SvgPicture.asset(AppAssets.gridSvg),
        shape:
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(kBorderRadius8)),
        itemBuilder: (context) {
          return [
            PopupMenuItem<int>(
                value: 1,
                padding: EdgeInsets.zero,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppAssets.campaignSvg),
                                Text(
                                  AppTexts.campaign,
                                  style: AppTextStyle.bodySmallRegular,
                                ),
                              ],
                            ),
                          ),
                          WidgetSpacer(
                            width: 30.w,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppAssets.eventSvg),
                                Text(
                                  AppTexts.event,
                                  style: AppTextStyle.bodySmallRegular,
                                ),
                              ],
                            ),
                          ),
                          WidgetSpacer(
                            width: 30.w,
                          ),
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppAssets.adSvg),
                                Text(
                                  AppTexts.ads,
                                  style: AppTextStyle.bodySmallRegular,
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                    WidgetSpacer(
                      height: 32.h,
                    ),
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 16.w),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                SvgPicture.asset(AppAssets.volunteerSvg),
                                Text(
                                  AppTexts.volunteers,
                                  style: AppTextStyle.bodySmallRegular,
                                ),
                              ],
                            ),
                          ),
                          const Expanded(child: SizedBox()),
                          WidgetSpacer(
                            width: 30.w,
                          ),
                          const Expanded(child: SizedBox()),
                        ],
                      ),
                    ),
                  ],
                )),
          ];
        },
        onSelected: (value) {});
  }
}
