import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/screens/components/buttons/common_event_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonEventWidget extends StatelessWidget {
  final String imageUrl, eventTitle, pageTitle, location, dateTime, hostName, hostImageUrl;
  final String? tag;
  final EdgeInsetsGeometry? margin;
  final double? eventImageHeight, eventImageWidth, buttonWidth;
  final Function()? onGoingTap, onEventEdit, onTap;
  final bool? isPrivate;
  final double? minusWidth;
  final int? isGoing;
  final GlobalEventModel eventModel;

  final String? endDate;
  final String? endTime;

  const CommonEventWidget(
      {super.key,
      required this.imageUrl,
      required this.eventTitle,
      required this.pageTitle,
      required this.location,
      required this.dateTime,
      required this.hostName,
      this.tag,
      this.onGoingTap,
      required this.hostImageUrl,
      this.margin,
      this.eventImageHeight,
      this.eventImageWidth,
      this.buttonWidth,
      this.onEventEdit,
      this.isPrivate = false,
      this.onTap,
      this.minusWidth,
      this.isGoing = 0,
      this.endDate,
      this.endTime,
      required this.eventModel});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: minusWidth != null ? Get.width - 62.w : Get.width - 32.w,
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(8.r),
            border: Border.all(color: AppColors.generalTertiary, width: 1)),
        margin: margin ?? EdgeInsets.only(right: 10.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            ClipRRect(
              borderRadius: const BorderRadius.only(
                  topLeft: Radius.circular(6), topRight: Radius.circular(6)),
              child: CustomCachedNetworkImage(
                imgUrl: addBaseUrlToImagePath(imageUrl),
                height: eventImageHeight ?? 180.h,
                width: eventImageWidth ?? Get.width - 32.w,
                // errorImg: splitFullNameToFirstAndLastName(eventTitle),
                boxFit: BoxFit.cover,
                borderRadius: kBorderRadius8,
                imageBorder: BorderRadius.only(
                  topLeft: Radius.circular(kBorderRadius8),
                  topRight: Radius.circular(kBorderRadius8),
                ),
                errorImage: Container(
                  height: eventImageHeight ?? 180.h,
                  width: eventImageWidth ?? Get.width - 32.w,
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
            ),
            Padding(
              padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisAlignment: MainAxisAlignment.end,
                children: [
                  if (tag != null)
                    Container(
                      padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 4.h),
                      decoration: BoxDecoration(
                          color: AppColors.secondary100,
                          borderRadius: BorderRadius.circular(400.r)),
                      child: Text(
                        "$tag",
                        style: AppTextStyle.captionMedium.copyWith(color: AppColors.secondary500),
                      ),
                    ),
                  Padding(
                    padding: EdgeInsets.symmetric(vertical: 6.h),
                    child: Text(
                      eventTitle,
                      style: AppTextStyle.bodyNormalBold,
                    ),
                  ),
                  if (pageTitle.isNotEmpty)
                    Padding(
                      padding: EdgeInsets.only(bottom: 8.h),
                      child: Text(
                        pageTitle,
                        style: AppTextStyle.captionBold.copyWith(color: AppColors.primary),
                      ),
                    ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.marker,
                        width: 16.w,
                        height: 16.w,
                      ),
                      WidgetSpacer(
                        width: 6.w,
                      ),
                      SizedBox(
                        width: minusWidth != null ? minusWidth! - 5.w : Get.width - 100.w,
                        child: Text(
                          location.isNotEmpty ? location : AppTexts.notAvailable,
                          style: AppTextStyle.captionRegular,
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  WidgetSpacer(
                    height: 8.h,
                  ),
                  Row(
                    children: [
                      SvgPicture.asset(
                        AppAssets.clockSvg,
                        width: 16.w,
                        height: 16.w,
                      ),
                      WidgetSpacer(
                        width: 6.w,
                      ),
                      Text(
                        dateTime,
                        style: AppTextStyle.captionRegular,
                      ),
                    ],
                  ),
                  WidgetSpacer(
                    height: 12.h,
                  ),
                  Row(
                    children: [
                      ClipOval(
                        child: CommonCacheNetworkLetter(
                          imgUrl: addBaseUrlToImagePath(hostImageUrl),
                          width: 18.h,
                          height: 18.h,
                          showPadding: false,
                          errorImg: splitFullNameToFirstAndLastName(hostName),
                          isPending: false,
                          errorImageSize: 7.sp,
                        ),
                      ),
                      WidgetSpacer(
                        width: 6.w,
                      ),
                      Text(
                        hostName,
                        style: AppTextStyle.captionRegular,
                      ),
                    ],
                  ),
                  if (isPrivate == false)
                    if (isGoing == 0)
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          MainButton(
                            width: Get.width,
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            onTap: onGoingTap,
                            height: 40.h,
                            title: isExpired(endDate, endTime) ? AppTexts.expired : AppTexts.going,
                            isActive: isExpired(endDate, endTime) ? false : true,
                          ),
                        ],
                      )
                    else
                      Column(
                        crossAxisAlignment: CrossAxisAlignment.center,
                        children: [
                          WidgetSpacer(
                            height: 16.h,
                          ),
                          CommonEventButton(
                            onTap: isExpired(endDate, endTime) ? null : onGoingTap,
                            title: isExpired(endDate, endTime) ? AppTexts.expired : AppTexts.going,
                            iconPath:
                                isExpired(endDate, endTime) ? null : AppAssets.checkRadioFilled,
                            color: isExpired(endDate, endTime)
                                ? AppColors.generalDisabled
                                : AppColors.primary100,
                            isActive: isExpired(endDate, endTime) ? false : true,
                            isBefore: true,
                            iconHeight: 15.94.h,
                            iconWidth: 15.94.w,
                            textColor:
                                isExpired(endDate, endTime) ? AppColors.generalOnDisabled : null,
                            padding: EdgeInsets.symmetric(vertical: 8.h),
                            mainAxisAlignment: MainAxisAlignment.center,
                          ),
                        ],
                      ),
                  if (margin != null)
                    WidgetSpacer(
                      height: 12.h,
                    ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }
}
