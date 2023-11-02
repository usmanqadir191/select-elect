import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class NotificationWidget extends StatelessWidget {
  final String? imageUrl, iconUrl;
  final String? name;
  final String? title;
  final String? description;
  final String? date;

  final bool? unRead;

  const NotificationWidget(
      {super.key,
      this.imageUrl,
      this.iconUrl,
      this.unRead,
      this.name,
      this.title,
      this.description,
      this.date});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: unRead == true ? AppColors.primary100 : AppColors.background,
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 14.w),
      child: Row(
        children: [
          CommonCacheNetworkLetter(
            imgUrl: imageUrl ?? "",
            height: 40.w,
            width: 40.w,
            isPending: true,
            errorImg: splitFullNameToFirstAndLastName(name ?? ""),
            secImage: iconUrl ?? AppAssets.commentSvg,
          ),
          WidgetSpacer(
            width: 16.w,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  title ?? "",
                  style: AppTextStyle.bodyNormalBold,
                ),
                Text(
                  description ?? "",
                  style: AppTextStyle.bodyNormalRegular,
                ),
                WidgetSpacer(
                  height: 2.h,
                ),
                Text(
                  "Tue at 11:30 AM",
                  style: AppTextStyle.bodySmallRegular
                      .copyWith(color: AppColors.generalSecondary),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
