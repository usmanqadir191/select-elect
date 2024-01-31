import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class UsersListItemWidget extends StatelessWidget {
  final String? imagePath;
  final String? title;
  final String? subTitle;
  final bool? isFollowed;
  final bool? isPending;
  final Function()? onPressed;
  final Function()? onFollowTap;
  final Function()? unfollowOnTap;
  final bool? showArrowForward;

  const UsersListItemWidget(
      {Key? key,
      this.imagePath,
      this.title,
      this.subTitle,
      this.isFollowed,
      this.onPressed,
      this.onFollowTap,
      this.unfollowOnTap,
      this.showArrowForward = false,
      this.isPending = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Expanded(
          child: GestureDetector(
            onTap: onPressed,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              mainAxisSize: MainAxisSize.min,
              children: [
                ClipOval(
                  child: CommonCacheNetworkLetter(
                    imgUrl: addBaseUrlToImagePath(imagePath),
                    width: 43.h,
                    height: 43.h,
                    errorImg: splitFullNameToFirstAndLastName(title ?? ""),
                    isPending: isPending,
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
                      Text(
                        title ?? "",
                        style: AppTextStyle.bodySmallRegular.copyWith(fontSize: 14.sp),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                      if (subTitle != null && subTitle!.isNotEmpty)
                        Padding(
                          padding: EdgeInsets.only(top: 4.h),
                          child: Text(
                            subTitle!,
                            style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 12.sp),
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                    ],
                  ),
                )
              ],
            ),
          ),
        ),
        if (showArrowForward == false && (onFollowTap != null || unfollowOnTap != null))
          MainButton(
            onTap: isFollowed! ? unfollowOnTap : onFollowTap,
            title: isFollowed! ? AppTexts.unfollow : AppTexts.follow,
            textColor: AppColors.white,
            height: 36.h,
            titleStyle:
                AppTextStyle.bodySmallBold.copyWith(color: AppColors.white, fontSize: 14.sp),
            isActive: true,
          )
        else if (showArrowForward == true)
          SvgPicture.asset(AppAssets.arrowForward),
      ],
    );
  }
}
