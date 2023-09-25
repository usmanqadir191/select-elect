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
  final Function() onTap, removeOnTap;

  const CommonSearchTile({
    super.key,
    this.isRecent,
    required this.searchText,
    required this.onTap,
    this.imageUrl,
    required this.removeOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            isRecent == true
                ? Expanded(
                    flex: 0,
                    child: SvgPicture.asset(
                      AppAssets.recentSvg,
                      width: 22.w,
                      height: 22.w,
                      fit: BoxFit.scaleDown,
                    ),
                  )
                : imageUrl != null && imageUrl!.isNotEmpty
                    ? Expanded(
                        flex: 0,
                        child: ClipOval(
                          child: CommonCacheNetworkLetter(
                            imgUrl: imageUrl ?? "",
                            height: 24.w,
                            width: 24.w,
                            errorImg: "Ac",
                            boxFit: BoxFit.cover,
                            borderRadius: kBorderRadius8,
                            // isPending: false,
                          ),
                        ),
                      )
                    : Expanded(
                        flex: 0,
                        child: SvgPicture.asset(
                          AppAssets.search1,
                          width: 22.w,
                          height: 22.w,
                        ),
                      ),
            WidgetSpacer(
              width: 16.w,
            ),
            Expanded(
              flex: 10,
              child: Text(
                searchText,
                style: AppTextStyle.bodyNormalRegular,
              ),
            ),
            GestureDetector(
              onTap: removeOnTap,
              child: SvgPicture.asset(
                AppAssets.cross,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
