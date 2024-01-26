import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticianProfileImage extends StatelessWidget {
  final String? coverImage, profile;
  final String? errorImage;
  final bool? isPublicView;
  final Function()? profilePicOnTap;
  final Function()? coverPicOnTap;

  const PoliticianProfileImage({
    super.key,
    required this.coverImage,
    required this.profile,
    this.errorImage,
    this.isPublicView = true,
    this.profilePicOnTap,
    this.coverPicOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 160.h,
          margin: EdgeInsets.only(bottom: 29.h),
          child: CachedNetworkImage(
            imageUrl: addBaseUrlToImagePath(coverImage),
            fit: BoxFit.cover,
            progressIndicatorBuilder: (context, url, downloadProgress) => Container(
                color: AppColors.generalPlaceHolder,
                child: const Center(child: CircularProgressIndicator.adaptive())),
            errorWidget: (context, url, error) => GestureDetector(
              onTap: coverPicOnTap,
              child: Container(
                color: AppColors.generalBG1,
                child: isPublicView!
                    ? null
                    : Center(
                        child: Padding(
                        padding: EdgeInsets.only(bottom: 50.h),
                        child: const Text(AppTexts.uploadYourCoverPhoto),
                      )),
              ),
            ),
          ),
        ),
        Positioned(
          bottom: 0.sp,
          left: 0,
          right: 0,
          child: Center(
            child: Stack(
              children: [
                Container(
                  height: 110.h,
                  width: 110.h,
                  decoration: BoxDecoration(
                      border: Border.all(color: AppColors.background, width: 1),
                      shape: BoxShape.circle),
                  child: ClipOval(
                      child: CommonCacheNetworkLetter(
                    imgUrl: addBaseUrlToImagePath(profile),
                    height: 110.h,
                    width: 110.w,
                    errorImg: errorImage,
                    errorImageSize: 30.sp,
                    showPadding: false,
                  )),
                ),
                if (isPublicView == false)
                  Positioned(
                      bottom: 6.h,
                      right: 0,
                      left: 62.w,
                      child: CommonIconButton(
                        onTap: profilePicOnTap ?? () {},
                        svg: AppAssets.camera,
                        boxShape: BoxShape.circle,
                        showBorder: false,
                        iconSize: 16.h,
                        isCenterAligned: true,
                        fillColor: AppColors.primary,
                        iconColor: AppColors.white,
                        padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                      ))
              ],
            ),
          ),
        ),
        if (isPublicView == false)
          Positioned(
              bottom: 40.w,
              right: 12.w,
              child: CommonIconButton(
                onTap: coverPicOnTap ?? () {},
                svg: AppAssets.camera,
                boxShape: BoxShape.circle,
                showBorder: false,
                iconSize: 16.h,
                isCenterAligned: true,
                fillColor: AppColors.primary,
                iconColor: AppColors.white,
                padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
              ))
      ],
    );
  }
}
