import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonDiscoverCard extends StatelessWidget {
  final String name, followers, imageUrl, errorImage;
  final bool isPolitician;
  final String? partyName, about;
  final Function()? onTap;
  final int? isFollowed;
  final Function()? followOnTap;

  const CommonDiscoverCard({
    super.key,
    required this.name,
    required this.followers,
    required this.isPolitician,
    this.about,
    required this.imageUrl,
    required this.errorImage,
    this.partyName,
    this.onTap,
    this.followOnTap,
    this.isFollowed = 0,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        width: 346.w,
        // margin: EdgeInsets.only(left: 16.w),
        padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
        decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(kBorderRadius8),
            border: Border.all(color: AppColors.generalTertiary)),
        child: Column(
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                Expanded(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.center,
                    children: [
                      ClipOval(
                        child: CommonCacheNetworkLetter(
                          imgUrl: imageUrl.contains("http")
                              ? imageUrl
                              : addBaseUrlToImagePath(imageUrl),
                          height: 40.w,
                          width: 40.w,
                          errorImg: errorImage,
                          boxFit: BoxFit.cover,
                          borderRadius: kBorderRadius8,
                        ),
                      ),
                      WidgetSpacer(
                        width: 16.w,
                      ),
                      Expanded(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            if (isPolitician &&
                                partyName != "" &&
                                partyName != null)
                              Text(
                                partyName ?? "",
                                style: AppTextStyle.captionBold
                                    .copyWith(color: AppColors.primary),
                                maxLines: 1,
                                overflow: TextOverflow.ellipsis,
                              ),
                            Text(
                              name,
                              style: AppTextStyle.bodyNormalBold
                                  .copyWith(color: AppColors.generalPrimary),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                            Text(
                              "$followers followers",
                              style: AppTextStyle.bodySmallRegular
                                  .copyWith(color: AppColors.generalSecondary),
                            ),
                          ],
                        ),
                      ),
                    ],
                  ),
                ),
                if (followOnTap != null)
                  MainButton(
                    title:
                        isFollowed == 1 ? AppTexts.unfollow : AppTexts.follow,
                    isActive: true,
                    padding:
                        EdgeInsets.symmetric(horizontal: 12.w, vertical: 6.h),
                    titleStyle: AppTextStyle.bodySmallBold
                        .copyWith(color: AppColors.background),
                    onTap: followOnTap,
                  ),
              ],
            ),
            if (about != null)
              WidgetSpacer(
                height: 16.h,
              ),
            if (about != null)
              Row(
                mainAxisAlignment: MainAxisAlignment.start,
                children: [
                  Expanded(
                    child: Text(
                      about!,
                      style: AppTextStyle.bodySmallRegular.copyWith(
                        color: AppColors.generalSecondary,
                      ),
                      maxLines: 2,
                      textAlign: TextAlign.start,
                      overflow: TextOverflow.ellipsis,
                    ),
                  ),
                ],
              )
          ],
        ),
      ),
    );
  }
}
