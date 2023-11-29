import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/utils/extra_function.dart';

class CustomCachedWithPendingAndErrorImg extends StatelessWidget {
  final String imgUrl;
  final double height, width;
  final double? borderRadius;
  final BoxFit? boxFit;
  final String? errorImg;
  final Color? errorImgColor;
  final Widget? errorImageName;
  final BorderRadiusGeometry? imageBorder;
  final Widget? errorImage;
  final bool? showPadding;
  final double? bottom, right, margin;

  const CustomCachedWithPendingAndErrorImg({
    Key? key,
    required this.imgUrl,
    required this.height,
    required this.width,
    this.borderRadius,
    this.errorImg,
    this.errorImageName,
    this.errorImgColor,
    this.imageBorder,
    this.boxFit,
    this.errorImage,
    this.showPadding = false,
    this.bottom,
    this.right,
    this.margin,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.all(showPadding == false ? 0.sp : margin ?? 5.sp),
          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl: imgUrl.contains("http") ? imgUrl : addBaseUrlToImagePath(imgUrl),
              progressIndicatorBuilder: (context, url, downloadProgress) => Container(
                color: AppColors.generalPlaceHolder,
                child: const Center(child: CircularProgressIndicator.adaptive()),
              ),
              errorWidget: (context, url, error) =>
                  errorImage ??
                  ClipRRect(
                      borderRadius: borderRadius != null
                          ? BorderRadius.circular(borderRadius!)
                          : BorderRadius.zero,
                      child: errorImg != null
                          ? Image.asset(
                              errorImg!,
                              width: width,
                              height: height,
                              fit: BoxFit.contain,
                            )
                          : Icon(
                              Icons.error,
                              size: 20.h,
                            )),
              height: height,
              width: width,
              fit: boxFit ?? BoxFit.cover,
            ),
          ),
        ),
        if (showPadding == true)
          Positioned(
              bottom: bottom ?? 7.h,
              right: right ?? 3.w,
              child: SvgPicture.asset(AppAssets.pendingSvg))
      ],
    );
  }
}
