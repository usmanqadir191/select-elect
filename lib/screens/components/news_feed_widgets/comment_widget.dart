import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/buttons/icon_button_with_count.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/components/user_avatar/user_avatar.dart';

class CommentWidget extends StatelessWidget {
  const CommentWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 4.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            flex: 1,
            child: UserAvatar(
              radius: 20.h,
            ),
          ),
          WidgetSpacer(
            width: 8.w,
          ),
          Expanded(
            flex: 9,
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Container(
                  padding: EdgeInsets.all(8.h),
                  decoration: BoxDecoration(
                      color: AppColors.generalBG1,
                      borderRadius: BorderRadius.circular(kBorderRadius8)),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.start,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.start,
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          Text(
                            "Cory Skinner",
                            style: AppTextStyle.bodySmallBold
                                .copyWith(fontSize: 14.sp),
                          ),
                          WidgetSpacer(
                            width: 5.w,
                          ),
                          Container(
                            height: 2,
                            width: 2,
                            decoration: const BoxDecoration(
                                shape: BoxShape.circle,
                                color: AppColors.generalSecondary),
                          ),
                          WidgetSpacer(
                            width: 5.w,
                          ),
                          Text(
                            "23m",
                            style: AppTextStyle.captionRegular
                                .copyWith(color: AppColors.generalSecondary),
                          ),
                        ],
                      ),
                      WidgetSpacer(
                        height: 2.h,
                      ),
                      Text(
                        "Congratulations, Let’s have some fun together, jfgf",
                        style: AppTextStyle.bodyNormalRegular
                            .copyWith(fontSize: 16.sp),
                      )
                    ],
                  ),
                ),
                WidgetSpacer(
                  height: 3.5.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    IconButtonWithCount(
                      iconWidth: 20.w,
                      iconHeight: 19.04.h,
                      iconPath: AssetNames.like,
                      countWithUnit: "200k",
                      color: AppColors.generalSecondary,
                    ),
                    WidgetSpacer(
                      width: 20.w,
                    ),
                    IconButtonWithCount(
                      iconWidth: 20.w,
                      iconHeight: 17.04.h,
                      iconPath: AssetNames.comment,
                      countWithUnit: "200k",
                      color: AppColors.generalSecondary,
                    ),
                  ],
                )
              ],
            ),
          ),
        ],
      ),
    );
  }
}
