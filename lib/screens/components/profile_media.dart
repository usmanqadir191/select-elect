import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';
import 'package:select_elect/screens/components/icon_image_component/svg_component.dart';

class ProfileMediaWidget extends StatelessWidget {
  final String? path;
  final bool? isVideo;
  final double? height;
  final double? width;
  final Function()? onTap;

  const ProfileMediaWidget(
      {Key? key, this.path, this.isVideo, this.height, this.width, this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Stack(
        children: [
          ImageDisplayComponent(
            imagePath: path ?? AppAssets.postImage,
            height: height ?? 128.h,
            width: 128.w,
            fit: BoxFit.cover,
            type: (path?.contains("http") ?? false) ? "network" : "asset",
          ),
          if (isVideo == true)
            Positioned(
                bottom: 10.h,
                left: 8.w,
                child: SvgDisplayComponent(
                  iconPath: AppAssets.play,
                  height: 24.h,
                  width: 24.w,
                ))
        ],
      ),
    );
  }
}
