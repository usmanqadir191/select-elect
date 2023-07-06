import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class CommonCandidateImage extends StatelessWidget {
  final String image;
  final double? width, height;
  final bool? showName;
  const CommonCandidateImage(
      {super.key, required this.image, this.height, this.width, this.showName = true});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          height: height ?? 220.h,
          width: width ?? 167.w,
          margin: EdgeInsets.only(left: 15.w, right: 12.w, top: 12.h, bottom: 12.h),
          padding: const EdgeInsets.all(2),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(kBorderRadius8),
            border: Border.all(color: AppColors.primary700, width: 2),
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
        showName == true
            ? Center(
                child: Container(
                  height: 210.h,
                  margin: EdgeInsets.symmetric(horizontal: 19.w, vertical: 18.h),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(kBorderRadius8),
                    gradient: LinearGradient(
                        begin: Alignment.center,
                        end: Alignment.bottomCenter,
                        stops: const [
                          0.3,
                          0.8,
                        ],
                        colors: [
                          Colors.black.withOpacity(0.1),
                          Colors.black.withOpacity(0.8),
                        ]),
                  ),
                ),
              )
            : SizedBox(),
        showName == true
            ? Positioned(
                bottom: 25.h,
                left: 25.w,
                child: Text(
                  "Joseph R. Biden",
                  style: AppTextStyle.bodySmallBold
                      .copyWith(color: AppColors.background, fontSize: 14.sp),
                ),
              )
            : SizedBox()
      ],
    );
  }
}
