import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';

class CustomCachedNetworkImage extends StatelessWidget {
  final String imgUrl;
  final double height, width;
  final double? borderRadius;
  final BoxFit? boxFit;
  final String? errorImg;
  final Color? errorImgColor;
  Widget? errorImageName;

  CustomCachedNetworkImage({
    Key? key,
    required this.imgUrl,
    required this.height,
    required this.width,
    this.borderRadius,
    this.errorImg,
    this.errorImageName,
    this.errorImgColor,
    this.boxFit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return imgUrl.isNotEmpty
        ? CachedNetworkImage(
            imageUrl: imgUrl,

            progressIndicatorBuilder: (context, url, downloadProgress) =>
                const Center(child: CircularProgressIndicator.adaptive()),
            errorWidget: (context, url, error) => ClipRRect(
                borderRadius: borderRadius != null
                    ? BorderRadius.circular(borderRadius!)
                    : null,
                child: errorImg != null
                    ? SvgPicture.asset(
                        errorImg!,
                        width: height,
                        height: width,
                        color: errorImgColor,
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
            ? SvgPicture.asset(
                errorImg!,
                width: height,
                height: width,
                color: errorImgColor,
                fit: boxFit ?? BoxFit.fill,
              )
            : Icon(
                Icons.error,
                size: 20.h,
              );
  }
}
