import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/helpers/app_colors.dart';

class CustomCachedNetworkImage extends StatelessWidget {
  final String imgUrl;
  final double height, width;
  final double? borderRadius;
  final BoxFit? boxFit;
  final String? errorImg;
  final Color? errorImgColor;
  final Widget? errorImageName;
  final BorderRadiusGeometry? imageBorder;
  final Widget? errorImage;
  final Widget? progress;

  const CustomCachedNetworkImage({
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
    this.progress,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return imgUrl.isNotEmpty
        ? CachedNetworkImage(
            imageUrl:
                imgUrl.contains("http") ? imgUrl : "$imagesBaseUrl$imgUrl",
            progressIndicatorBuilder: (context, url, downloadProgress) =>
                Container(
              color: AppColors.generalPlaceHolder,
              child: const Center(child: CircularProgressIndicator.adaptive()),
            ),
            errorWidget: (context, url, error) =>
                errorImage ??
                ClipRRect(
                    borderRadius: borderRadius != null
                        ? BorderRadius.circular(borderRadius!)
                        : imageBorder!,
                    child: errorImg != null
                        ? Image.asset(
                            errorImg!,
                            width: width,
                            height: height,
                            fit: boxFit ?? BoxFit.fill,
                          )
                        : Icon(
                            Icons.error,
                            size: 20.h,
                          )),
            height: height,
            width: width,
            fit: boxFit ?? BoxFit.cover,
          )
        : errorImg != null
            ? ClipRRect(
                borderRadius: imageBorder ?? BorderRadius.circular(0),
                child: Image.asset(
                  errorImg!,
                  width: width,
                  height: height,
                  color: errorImgColor,
                  fit: boxFit ?? BoxFit.fill,
                ),
              )
            : Icon(
                Icons.error,
                size: 20.h,
              );
  }
}
