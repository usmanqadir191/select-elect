import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';

class PoliticianProfileImage extends StatelessWidget {
  final String coverImage, profile;

  const PoliticianProfileImage({
    super.key,
    required this.coverImage,
    required this.profile,
  });

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: double.infinity,
          height: 160.h,
          margin: EdgeInsets.only(bottom: 29.h),
          child: Image.asset(
            coverImage,
            height: 160.h,
            width: double.infinity,
            fit: BoxFit.cover,
          ),
        ),
        Positioned(
          bottom: 0.sp,
          left: 145.w,
          child: Stack(
            children: [
              Container(
                height: 100.h,
                width: 100.h,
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
            ],
          ),
        ),
      ],
    );
  }
}
