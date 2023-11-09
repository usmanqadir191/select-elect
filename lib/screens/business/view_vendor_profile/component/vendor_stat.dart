import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class VendorStats extends StatelessWidget {
  final String vendorName, position;
  final String followers, likes;
  final String? stateCity;
  final bool? isPrivateView, isFollowed, isLiked;
  final Function() followOnTap, likeOnTap, editProfileOnTap;
  final Function()? followerOnTap, likesOnTap;

  const VendorStats({
    super.key,
    required this.vendorName,
    required this.position,
    required this.followers,
    required this.likes,
    required this.followOnTap,
    required this.likeOnTap,
    this.isPrivateView = true,
    this.stateCity,
    this.followerOnTap,
    this.likesOnTap,
    required this.editProfileOnTap,
    this.isFollowed = false,
    this.isLiked = false,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Padding(
          padding: EdgeInsets.symmetric(horizontal: 16.w),
          child: Column(
            children: [
              Text(
                vendorName,
                style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp),
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
              ),
              if (position.isNotEmpty)
                Text(
                  position,
                  style: AppTextStyle.bodyNormalMedium
                      .copyWith(color: AppColors.generalPrimary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              if (stateCity != null && stateCity!.isNotEmpty)
                Text(
                  stateCity ?? "",
                  style: AppTextStyle.captionRegular
                      .copyWith(color: AppColors.generalSecondary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
            ],
          ),
        ),
        WidgetSpacer(
          height: 8.h,
        ),
        Padding(
          padding: EdgeInsets.symmetric(vertical: 8.h, horizontal: 16.w),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              ///followers count and on tap
              ///in private view
              Expanded(
                child: GestureDetector(
                    onTap: isPrivateView! ? followerOnTap : null,
                    child: commonStateCount(AppTexts.followers, followers)),
              ),

              ///endorsed count and on tap
              Expanded(
                child: GestureDetector(
                  onTap: isPrivateView! ? likesOnTap : null,
                  child: commonStateCount(AppTexts.likes, likes),
                ),
              ),
            ],
          ),
        ),
        if (isPrivateView == false)
          Container(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 0.h),
            child: Column(
              children: [
                WidgetSpacer(
                  height: 3.h,
                ),
                Row(
                  children: [
                    Expanded(
                      child: MainButton(
                          title: isFollowed! ? AppTexts.unfollow : AppTexts.follow,
                          isActive: true,
                          titleStyle: AppTextStyle.bodySmallBold
                              .copyWith(color: AppColors.background),
                          onTap: followOnTap),
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    CommonIconButton(
                        svg: isLiked! ? AppAssets.likedSvg : AppAssets.linkSvg,
                        onTap: likeOnTap),
                  ],
                ),
              ],
            ),
          ),
        if (isPrivateView == true)
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
            child: MainButtonWithIcon(
              onTap: editProfileOnTap,
              title: AppTexts.editProfile,
              iconPath: AppAssets.editSvg,
              isOutlined: true,
              isActive: true,
              isBefore: true,
              iconHeight: 15.94.h,
              iconWidth: 15.94.w,
              mainAxisAlignment: MainAxisAlignment.center,
            ),
          ),
      ],
    );
  }

  ///common state count widget
  commonStateCount(String title, String count) {
    return Column(
      children: [
        Text(
          count,
          style: AppTextStyle.bodyNormalBold
              .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
        ),
        Text(
          title,
          style: AppTextStyle.captionRegular.copyWith(color: AppColors.generalSecondary),
        ),
      ],
    );
  }

  ///likes state button
  likesCountStateButton() {
    return Column(
      children: [
        Text(
          likes,
          style: AppTextStyle.bodyNormalBold
              .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
        ),
        Text(
          AppTexts.likes,
          style: AppTextStyle.captionRegular
              .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
        ),
      ],
    );
  }
}
