import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/utils/extra_function.dart';

class CommonCandidateImage extends StatelessWidget {
  final String image;
  final double? width, height;
  final bool? showName;
  final int? index;
  final String? name;
  final double? borderRadius;
  final BoxBorder? border;
  final String? errorImage;
  final Alignment? alignment;

  final double? errorImageFontSize;

  const CommonCandidateImage(
      {super.key,
      required this.image,
      this.height,
      this.width,
      this.border,
      this.showName = true,
      this.index,
      this.name,
      this.borderRadius,
      this.errorImage,
      this.errorImageFontSize,
      this.alignment});

  @override
  Widget build(BuildContext context) {
    return Container(
      height: height ?? 220.h,
      width: width ?? Get.width,
      // margin: EdgeInsets.only(left: 15.w, right: 12.w, top: 8.h),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(kBorderRadius8),
        border: border ??
            Border.all(
                color: index == 1 ? AppColors.secondary : AppColors.primary700,
                width: 2.w),
      ),
      child: Stack(
        children: [
          Container(
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(kBorderRadius8),
              border: Border.all(color: AppColors.background, width: 2.w),
            ),
            child: ClipRRect(
                borderRadius: BorderRadius.circular(kBorderRadius8),
                child: CachedNetworkImage(
                  imageUrl: image.contains("http")
                      ? image
                      : addBaseUrlToImagePath(image),
                  progressIndicatorBuilder: (context, url, downloadProgress) =>
                      const Center(child: CircularProgressIndicator.adaptive()),
                  errorWidget: (context, url, error) => ClipRRect(
                    borderRadius: borderRadius != null
                        ? BorderRadius.circular(borderRadius!)
                        : BorderRadius.circular(kBorderRadius8),
                    child: Container(
                      width: height ?? 220.w,
                      height: width ?? Get.width,
                      alignment: alignment ?? Alignment.topCenter,
                      decoration: BoxDecoration(
                          color: AppColors.secondary100,
                          borderRadius: BorderRadius.circular(kBorderRadius8)),
                      child: Padding(
                        padding:
                            EdgeInsets.only(top: alignment != null ? 0 : 15.h),
                        child: Text(
                          errorImage?.toString() ?? "",
                          textAlign: TextAlign.center,
                          style: AppTextStyle.bodySmallBold.copyWith(
                            fontSize: errorImageFontSize ?? 45.sp,
                            color: AppColors.secondary500,
                          ),
                        ),
                      ),
                    ),
                  ),
                  height: height ?? 220.w,
                  width: width ?? Get.width,
                  fit: BoxFit.cover,
                )),
          ),
          showName == true
              ? Positioned(
                  left: 0.3,
                  right: 0.3,
                  bottom: 0.3,
                  child: Container(
                    height: 224.h,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(6.5),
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
                  left: 10.w,
                  right: 10.w,
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.center,
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Center(
                        child: Text(
                          name ?? "",
                          style: AppTextStyle.bodySmallBold.copyWith(
                              color: AppColors.background, fontSize: 14.sp),
                          overflow: TextOverflow.ellipsis,
                          maxLines: 2,
                        ),
                      ),
                    ],
                  ),
                )
              : const SizedBox()
        ],
      ),
    );
  }
}
