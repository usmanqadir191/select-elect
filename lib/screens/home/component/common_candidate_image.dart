import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class CommonCandidateImage extends StatelessWidget {
  final String image;
  final double? width, height;
  final bool? showName;
  final int? index;
  final BoxBorder? border;
  const CommonCandidateImage(
      {super.key,
      required this.image,
      this.height,
      this.width,
      this.border,
      this.showName = true,
      this.index});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: height ?? 220.h,
          width: width ?? 167.w,
          margin: EdgeInsets.only(left: 15.w, right: 12.w, top: 8.h),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(kBorderRadius8),
            border: border ??
                Border.all(
                    color:
                        index == 1 ? AppColors.secondary : AppColors.primary700,
                    width: 2.w),
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(kBorderRadius8),
              border: Border.all(color: AppColors.background, width: 2.w),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(kBorderRadius8),
              child: Image.asset(
                image,
                height: height ?? 220.h,
                width: width ?? 167.w,
                fit: BoxFit.cover,
              ),
            ),
          ),
        ),
        showName == true
            ? Positioned(
                left: 18.w,
                //  bottom: 12.h,
                child: Container(
                  height: 224.h,
                  width: 148.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(kBorderRadius8),
                    gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        stops: const [
                          0.1,
                          0.8,
                        ],
                        colors: [
                          Colors.black.withOpacity(0),
                          Colors.black.withOpacity(0.8),
                        ]),
                  ),
                ),
              )
            : const SizedBox(),
        showName == true
            ? Positioned(
                bottom: 15.h,
                left: 25.w,
                child: Text(
                  "Joseph R. Biden",
                  style: AppTextStyle.bodySmallBold
                      .copyWith(color: AppColors.background, fontSize: 14.sp),
                ),
              )
            : const SizedBox()
      ],
    );
  }
}
