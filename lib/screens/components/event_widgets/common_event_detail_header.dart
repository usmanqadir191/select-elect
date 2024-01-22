import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/common_event_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../../helpers/app_assets.dart';

class CommonEventDetailHeader extends StatelessWidget {
  final String eventImage, eventTitle, tags, endDate, endTime;

  final bool? isGoing, isPrivate;
  final Function()? goingOnTap, onGoingTap, onEventEdit;

  const CommonEventDetailHeader(
      {super.key,
      required this.eventImage,
      required this.eventTitle,
      required this.tags,
      this.isGoing = false,
      this.goingOnTap,
      this.onGoingTap,
      this.isPrivate,
      this.onEventEdit,
      required this.endDate,
      required this.endTime});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CustomCachedNetworkImage(
          imgUrl: addBaseUrlToImagePath(eventImage),
          height: 160.h,
          width: double.infinity,
          errorImg: splitFullNameToFirstAndLastName(eventTitle),
          boxFit: BoxFit.cover,
          borderRadius: kBorderRadius8,
          imageBorder: BorderRadius.only(
            topLeft: Radius.circular(kBorderRadius8),
            topRight: Radius.circular(kBorderRadius8),
          ),
          errorImage: Container(
            height: 160.h,
            width: double.infinity,
            alignment: Alignment.center,
            decoration: const BoxDecoration(color: AppColors.secondary100),
            child: Text(
              splitFullNameToFirstAndLastName(eventTitle),
              textAlign: TextAlign.center,
              style: AppTextStyle.bodySmallBold.copyWith(
                fontSize: 60.sp,
                color: AppColors.secondary500,
              ),
            ),
          ),
        ),
        WidgetSpacer(
          height: 16.h,
        ),
        // if (tags.isNotEmpty)
        //   Container(
        //     padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
        //     decoration: BoxDecoration(
        //         color: AppColors.secondary100, borderRadius: BorderRadius.circular(400.r)),
        //     child: Text(
        //       tags,
        //       style: AppTextStyle.captionMedium.copyWith(color: AppColors.secondary500),
        //     ),
        //   ),
        // WidgetSpacer(
        //   height: 8.h,
        // ),
        // Text(
        //   pageTitle,
        //   style: AppTextStyle.captionBold.copyWith(color: AppColors.primary),
        // ),
        Text(
          eventTitle,
          style: AppTextStyle.headingsH5,
        ),
        WidgetSpacer(
          height: 16.h,
        ),
        if (isPrivate == true)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: MainButtonWithIcon(
              onTap: onEventEdit,
              title: AppTexts.editEvent,
              iconPath: AppAssets.editSvg,
              isOutlined: true,
              isActive: true,
              isBefore: true,
              iconHeight: 15.94.h,
              iconWidth: 15.94.w,
              mainAxisAlignment: MainAxisAlignment.center,
            ),
          )
        else if (isGoing == false)
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: MainButton(
              title: isExpired(endDate, endTime) ? AppTexts.expired : AppTexts.going,
              onTap: goingOnTap,
              isActive: isExpired(endDate, endTime) ? false : true,
            ),
          )
        else
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: CommonEventButton(
              onTap: goingOnTap,
              title: isExpired(endDate, endTime) ? AppTexts.expired : AppTexts.going,
              iconPath: isExpired(endDate, endTime) ? null : AppAssets.checkRadioFilled,
              color: isExpired(endDate, endTime) ? AppColors.generalDisabled : AppColors.primary100,
              isActive: isExpired(endDate, endTime) ? false : true,
              isBefore: true,
              iconHeight: 15.94.h,
              iconWidth: 15.94.w,
              textColor: isExpired(endDate, endTime)
                  ? AppColors.generalOnDisabled
                  : AppColors.generalPrimary,
              mainAxisAlignment: MainAxisAlignment.center,
            ),
          ),
      ],
    );
  }
}
