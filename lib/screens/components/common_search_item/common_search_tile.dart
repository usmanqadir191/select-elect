import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class CommonSearchTile extends StatelessWidget {
  final bool? isRecent;
  final String searchText;
  final String? imageUrl;
  final Function() onTap;
  const CommonSearchTile({
    super.key,
    this.isRecent,
    required this.searchText,
    required this.onTap,
    this.imageUrl,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          isRecent == true
              ? SvgPicture.asset(
                  AppAssets.recentSvg,
                  width: 20.w,
                  height: 20.w,
                  fit: BoxFit.scaleDown,
                )
              : imageUrl != null && imageUrl!.isNotEmpty
                  ? ClipOval(
                      child: CommonCacheNetworkLetter(
                        imgUrl: imageUrl ?? "",
                        height: 24.w,
                        width: 24.w,
                        errorImg: "Ac",
                        boxFit: BoxFit.cover,
                        borderRadius: kBorderRadius8,
                      ),
                    )
                  : SvgPicture.asset(
                      AppAssets.search,
                      // width: 24.w,
                      // height: 24.w,
                    ),
          WidgetSpacer(
            width: 16.w,
          ),
          Expanded(
            child: Text(
              searchText,
              style: AppTextStyle.bodyNormalRegular,
            ),
          ),
          SvgPicture.asset(
            AppAssets.cross,
            width: 24.w,
            height: 24.w,
          ),
        ],
      ),
    );
  }
}
