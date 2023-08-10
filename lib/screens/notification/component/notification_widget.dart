import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class NotificationWidget extends StatelessWidget {
  final String? imageUrl, iconUrl;
  final String? notificationText;

  final bool? unRead;

  const NotificationWidget(
      {super.key, this.imageUrl, this.iconUrl, this.notificationText, this.unRead});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: unRead == true ? AppColors.primary100 : AppColors.background,
      padding: EdgeInsets.symmetric(vertical: 12.h, horizontal: 14.w),
      child: Row(
        children: [
          CommonCacheNetworkLetter(
            imgUrl: imageUrl ??
                "https://images.unsplash.com/photo-1438761681033-6461ffad8d80?ixlib=rb-4.0.3&ixid=M3wxMjA3fDB8MHxzZWFyY2h8MTV8fGh1bWFufGVufDB8fDB8fHww&auto=format&fit=crop&w=800&q=60",
            height: 40.w,
            width: 40.w,
            showPendingWidget: true,
            isPending: true,
            secImage: iconUrl ?? AppAssets.commentSvg,
          ),
          WidgetSpacer(
            width: 16.w,
          ),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              SizedBox(
                width: 295.w,
                child: RichText(
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  text: TextSpan(
                    text: 'Corry Skinner',
                    style: AppTextStyle.bodyNormalBold,
                    children: <TextSpan>[
                      TextSpan(
                          text:
                              ' replied on your comment: ”Its okay, we need to go there anyways so lets bring him along and have no worries, hope this finds you well”',
                          style: AppTextStyle.bodyNormalRegular),
                    ],
                  ),
                ),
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
          )
        ],
      ),
    );
  }
}
