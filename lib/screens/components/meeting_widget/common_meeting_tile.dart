import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonMeetingTile extends StatelessWidget {
  final String meetingTitle, dateOrTime, imageUrl, hostName;
  final bool? isOnline;
  final String? meetingLink, venue;

  const CommonMeetingTile({
    super.key,
    required this.meetingTitle,
    this.venue,
    required this.dateOrTime,
    required this.imageUrl,
    required this.hostName,
    this.isOnline = false,
    this.meetingLink,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
      decoration: BoxDecoration(
          border: Border.all(color: AppColors.generalTertiary),
          borderRadius: BorderRadius.circular(8.r)),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            meetingTitle,
            style: AppTextStyle.bodyNormalBold,
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Row(
            children: [
              SvgPicture.asset(
                isOnline == true ? AppAssets.urlLinkSvg : AppAssets.marker,
                height: 16.w,
                width: 13.w,
              ),
              WidgetSpacer(
                width: 6.h,
              ),
              SizedBox(
                width: Get.width - 100.w,
                child: Text(
                  isOnline == true ? meetingLink ?? "" : venue ?? "",
                  style: AppTextStyle.captionRegular,
                  overflow: TextOverflow.ellipsis,
                  maxLines: 1,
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
                height: 16.w,
                width: 13.w,
              ),
              WidgetSpacer(
                width: 6.h,
              ),
              Text(
                dateOrTime,
                style: AppTextStyle.captionRegular,
              ),
            ],
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.start,
            children: [
              ClipOval(
                child: CommonCacheNetworkLetter(
                  imgUrl: addBaseUrlToImagePath(imageUrl),
                  width: 18.h,
                  height: 18.h,
                  errorImg: splitFullNameToFirstAndLastName(hostName),
                  isPending: false,
                  showPadding: false,
                  errorImageSize: 11.sp,
                ),
              ),
              WidgetSpacer(
                width: 6.h,
              ),
              Row(
                children: [
                  Text(
                    "Hosted By: ",
                    style: AppTextStyle.captionRegular.copyWith(color: AppColors.generalPrimary),
                  ),
                  Text(
                    hostName,
                    style: AppTextStyle.captionRegular.copyWith(color: AppColors.generalPrimary),
                  ),
                ],
              ),
            ],
          )
        ],
      ),
    );
  }
}
