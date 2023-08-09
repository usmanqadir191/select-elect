import 'package:flutter/material.dart';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';

class CommonCacheNetworkIcon extends StatelessWidget {
  final String imgUrl;
  final double height, width;
  final double? borderRadius;
  final BoxFit? boxFit;
  final String? errorImg;
  final Color? errorImgColor;
  final bool? isPending, showPendingWidget;

  const CommonCacheNetworkIcon({
    Key? key,
    required this.imgUrl,
    required this.height,
    required this.width,
    this.borderRadius,
    this.errorImg,
    this.errorImgColor,
    this.boxFit,
    this.isPending,
    this.showPendingWidget = true,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        Container(
          width: 40.w,
          height: 40.w,
          margin: EdgeInsets.all(5.sp),
          decoration: BoxDecoration(color: AppColors.primary100, shape: BoxShape.circle),
          child: CachedNetworkImage(
            imageUrl: imgUrl,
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
        ),
        // if (isPending == true)
        //   WidgetSpacer(
        //     width: 5.w,
        //   ),
        if (isPending == true)
          Positioned(
              bottom: 7.h, right: 3.w, child: SvgPicture.asset(AppAssets.pendingSvg))
      ],
    );
  }
}
