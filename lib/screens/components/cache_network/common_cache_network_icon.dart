import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CommonCacheNetworkIcon extends StatelessWidget {
  final String? imgUrl;
  final double height, width;
  final double? bgHeight, bgWidth;
  final double? borderRadius;
  final BoxFit? boxFit;
  final String? errorImg;
  final Color? errorImgColor;

  const CommonCacheNetworkIcon({
    Key? key,
    this.imgUrl,
    required this.height,
    required this.width,
    this.borderRadius,
    this.errorImg,
    this.errorImgColor,
    this.boxFit,
    this.bgHeight,
    this.bgWidth,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: bgWidth ?? 40.w,
      height: bgHeight ?? 40.w,
      margin: EdgeInsets.all(5.sp),
      decoration: const BoxDecoration(
          color: AppColors.primary100, shape: BoxShape.circle),
      child: CachedNetworkImage(
        imageUrl: imgUrl.toString(),
        height: height,
        width: width,
        fit: boxFit ?? BoxFit.cover,
        progressIndicatorBuilder: (context, url, downloadProgress) =>
            const CircularProgressIndicator.adaptive(),
        errorWidget: (context, url, error) => ClipRRect(
          borderRadius: BorderRadius.circular(2),
          child: Image.asset(errorImg!),
        ),
      ),
    );
  }
}
