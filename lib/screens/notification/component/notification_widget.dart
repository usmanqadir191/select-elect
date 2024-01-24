import 'package:flutter/material.dart';
import 'package:flutter_html/flutter_html.dart';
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
            width: 8.w,
          ),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                RichText(
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                  text: TextSpan(children: [
                    WidgetSpan(
                      child: Html(
                        data: title,
                        shrinkWrap: true,
                        style: {
                          "b": Style(
                            fontSize: FontSize(16),
                            textAlign: TextAlign.left,
                          ),
                          '*': Style(
                              margin: Margins.zero,
                              maxLines: 3,
                              textOverflow: TextOverflow.ellipsis),
                        },
                      ),
                    ),
                    // TextSpan(
                    //     text: " ${description ?? ""}",
                    //     style: AppTextStyle.bodyNormalRegular
                    //         .copyWith(fontSize: 14.sp)
                    // )
                  ]),
                ),
                WidgetSpacer(
                  height: 2.h,
                ),
                Text(
                  date ?? "",
                  style: AppTextStyle.bodySmallRegular.copyWith(color: AppColors.generalSecondary),
                )
              ],
            ),
          )
        ],
      ),
    );
  }
}
