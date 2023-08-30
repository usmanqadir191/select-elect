import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class CommonCacheNetworkLetter extends StatelessWidget {
  final String imgUrl;
  final double height, width;
  final double? borderRadius;
  final BoxFit? boxFit;
  final String? errorImg, secImage;
  final Color? errorImgColor;
  final bool? isPending;
  final bool? showPadding;
  final double? errorImageSize;

  const CommonCacheNetworkLetter({
    Key? key,
    required this.imgUrl,
    required this.height,
    required this.width,
    this.borderRadius,
    this.errorImg,
    this.errorImgColor,
    this.boxFit,
    this.isPending,
    this.secImage,
    this.showPadding = true,
    this.errorImageSize,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          margin: EdgeInsets.all(showPadding == false ? 0 : 5.sp),
          child: ClipOval(
            child: CachedNetworkImage(
              imageUrl: imgUrl,
              height: height,
              width: width,
              fit: boxFit ?? BoxFit.cover,
              progressIndicatorBuilder: (context, url, downloadProgress) =>
                  Container(
                      color: AppColors.generalPlaceHolder,
                      child: const CircularProgressIndicator.adaptive()),
              errorWidget: (context, url, error) => ClipRRect(
                borderRadius: BorderRadius.circular(2),
                child: Container(
                  width: 90.w,
                  height: 90.w,
                  alignment: Alignment.center,
                  decoration: const BoxDecoration(
                      color: AppColors.secondary100, shape: BoxShape.circle),
                  child: Text(
                    errorImg?.toString() ?? "",
                    textAlign: TextAlign.center,
                    style: AppTextStyle.bodySmallBold.copyWith(
                      fontSize: errorImageSize ?? 14.sp,
                      color: AppColors.secondary500,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
        // if (isPending == true)
        //   WidgetSpacer(
        //     width: 5.w,
        //   ),
        if (isPending == true)
          Positioned(
              bottom: 7.h,
              right: 3.w,
              child: SvgPicture.asset(secImage ?? AppAssets.pendingSvg))
      ],
    );
    // : CachedNetworkImage(
    //     imageUrl: imgUrl,
    //     height: height,
    //     width: width,
    //     fit: boxFit ?? BoxFit.cover,
    //     // maxHeightDiskCache: int.tryParse(height.toString()),
    //     // maxWidthDiskCache: int.tryParse(width.toString()),
    //     progressIndicatorBuilder: (context, url, downloadProgress) =>
    //         const CircularProgressIndicator.adaptive(),
    //     errorWidget: (context, url, error) => ClipRRect(
    //       borderRadius: BorderRadius.circular(2),
    //       child: Container(
    //         width: 90.w,
    //         height: 80.w,
    //         decoration: const BoxDecoration(
    //             color: AppColors.secondary100, shape: BoxShape.circle),
    //         child: Center(
    //             child: Text(
    //           errorImg?.toString() ?? "",
    //           style: AppTextStyle.bodySmallBold.copyWith(
    //             fontSize: errorImageSize ?? 14.sp,
    //             color: AppColors.secondary500,
    //           ),
    //         )),
    //       ),
    //     ),
    //   );
  }
}
