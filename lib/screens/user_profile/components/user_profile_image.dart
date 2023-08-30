import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';

class UserProfileImage extends StatelessWidget {
  final String coverImage, profile;
  final bool? isPublicView;
  final Function()? profilePicOnTap;
  final Function()? coverPicOnTap;

  const UserProfileImage({
    super.key,
    required this.coverImage,
    required this.profile,
    this.isPublicView = false,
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
          margin: EdgeInsets.only(bottom: 42.h),
          child: Image.asset(
            coverImage,
            height: 160.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          bottom: 0.sp,
          left: 0,
          right: 0,
          child: Stack(
            alignment: Alignment.center,
            children: [
              Container(
                height: 100.h,
                width: 100.h,
                margin: EdgeInsets.all(4.h),
                decoration: BoxDecoration(
                    border: Border.all(color: AppColors.background, width: 1),
                    shape: BoxShape.circle),
                child: ClipOval(
                  child: Image.asset(
                    profile,
                    height: 100.h,
                    width: 100.h,
                    fit: BoxFit.cover,
                  ),
                ),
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
                      padding:
                          EdgeInsets.symmetric(horizontal: 8.w, vertical: 8.h),
                    ))
            ],
          ),
        ),
        if (isPublicView == false)
          Positioned(
              bottom: 58.h,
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
