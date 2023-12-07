import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';

import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class DrawerExpandableData extends StatelessWidget {
  final String creationHeading;
  final Function() createOnTap;

  const DrawerExpandableData(
      {super.key, required this.creationHeading, required this.createOnTap});

  @override
  Widget build(BuildContext context) {
    return Container(
        child: Column(
      children: [
        WidgetSpacer(
          height: 7.h,
        ),
        GestureDetector(
          onTap: createOnTap,
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 6.w),
            child: Row(
              children: [
                SvgPicture.asset(
                  AppAssets.add,
                  color: AppColors.generalPrimary,
                ),
                WidgetSpacer(
                  width: 16.w,
                ),
                Text(
                  creationHeading,
                  style: AppTextStyle.bodySmallRegular,
                )
              ],
            ),
          ),
        ),
        WidgetSpacer(
          height: 16.h,
        ),
        ListView.builder(
          itemCount: 2,
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemBuilder: (context, index) {
            return Container(
              margin: EdgeInsets.only(bottom: 8.h),
              child: Row(
                children: [
                  ClipOval(
                    child: CommonCacheNetworkLetter(
                      imgUrl: addBaseUrlToImagePath(""),
                      width: 32.h,
                      height: 32.h,
                      errorImg: "AB",
                      errorImageSize: 11.sp,
                      isPending: false,
                    ),
                  ),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        "Meeting title",
                        style: AppTextStyle.bodySmallRegular,
                      ),
                      Text(
                        "23 Oct at 12:00 PM – 1:00 AM",
                        style: AppTextStyle.captionRegular
                            .copyWith(color: AppColors.generalSecondary),
                      )
                    ],
                  )
                ],
              ),
            );
          },
        )
      ],
    ));
  }
}
