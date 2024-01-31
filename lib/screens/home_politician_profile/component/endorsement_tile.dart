import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class EndorsementTile extends StatelessWidget {
  final String? title;
  final String? imagePath;
  final String? date;
  final String? comment;
  final Function()? onTap;

  const EndorsementTile(
      {super.key, this.title, this.imagePath, this.date, this.comment, this.onTap});

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipOval(
            child: CommonCacheNetworkLetter(
              imgUrl: addBaseUrlToImagePath(imagePath),
              width: 40.h,
              height: 40.h,
              errorImg: splitFullNameToFirstAndLastName(title ?? ""),
              isPending: false,
            ),
          ),
          WidgetSpacer(
            width: 8.w,
          ),
          Expanded(
            child: Container(
              padding: EdgeInsets.symmetric(
                  horizontal: 8.w, vertical: comment != null && comment!.isNotEmpty ? 8.h : 16.h),
              decoration: BoxDecoration(
                  color: AppColors.generalBGG, borderRadius: BorderRadius.circular(kBorderRadius8)),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Flexible(
                        child: Text(
                          title ?? "",
                          style: AppTextStyle.bodySmallBold.copyWith(
                            fontSize: 14.sp,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                      WidgetSpacer(
                        width: 4.w,
                      ),
                      Text(
                        "·",
                        style: AppTextStyle.bodySmallBold,
                      ),
                      WidgetSpacer(
                        width: 4.w,
                      ),
                      if (date != null && date!.isNotEmpty)
                        Text(
                          formatTheDateTimeForEndorsement(date!),
                          //"23 Jun at 3:05 PM",
                          style: AppTextStyle.bodyNormalRegular.copyWith(
                            color: AppColors.generalPrimary,
                            fontSize: 12.sp,
                          ),
                        ),
                    ],
                  ),
                  if (comment != null && comment!.isNotEmpty)
                    SizedBox(
                      width: 294.w,
                      child: Text(
                        comment ?? "",
                        style: AppTextStyle.bodyNormalRegular.copyWith(
                          fontSize: 16.sp,
                        ),
                      ),
                    ),
                ],
              ),
            ),
          )
        ],
      ),
    );
  }
}
