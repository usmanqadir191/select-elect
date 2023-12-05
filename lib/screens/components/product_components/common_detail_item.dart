import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../../../helpers/app_assets.dart';

class CommonDetailItem extends StatelessWidget {
  final String imgUrl, qty, heading, price;
  const CommonDetailItem(
      {super.key,
      required this.imgUrl,
      required this.qty,
      required this.heading,
      required this.price});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: EdgeInsets.only(bottom: 12.h),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ClipRRect(
            borderRadius: BorderRadius.circular(8.r),
            child: CachedNetworkImage(
                imageUrl: addBaseUrlToImagePath(imgUrl),
                fit: BoxFit.cover,
                height: 80.h,
                width: 80.h,
                progressIndicatorBuilder: (context, url, downloadProgress) => Container(
                    color: AppColors.generalPlaceHolder,
                    child: const Center(child: CircularProgressIndicator.adaptive())),
                errorWidget: (context, url, error) => Container(
                      height: 80.h,
                      width: 80.h,
                      color: AppColors.generalPlaceHolder,
                    )),
          ),
          WidgetSpacer(
            width: 16.h,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                "${AppTexts.qty}: $qty",
                style: AppTextStyle.captionMedium
                    .copyWith(color: AppColors.generalSecondary),
              ),
              Text(
                heading,
                style: AppTextStyle.bodyNormalBold,
              ),
              Text(
                "\$$price",
                style: AppTextStyle.bodySmallRegular,
              ),
            ],
          )
        ],
      ),
    );
  }
}
