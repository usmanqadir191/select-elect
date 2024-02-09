import 'dart:io';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network.dart';
import 'package:select_elect/utils/extra_function.dart';

import '../buttons/icon_button.dart';

class ImageSelectedWidget extends StatelessWidget {
  final double? height;
  final double? width;
  final File? image;
  final String? networkImagePath;
  final Function()? onTap;
  final Function()? previewOnTap;
  final bool? forMeeting;
  final bool? showDownload;

  const ImageSelectedWidget(
      {Key? key,
      this.height,
      this.width,
      this.image,
      this.onTap,
      this.previewOnTap,
      this.networkImagePath,
      this.showDownload = false,
      this.forMeeting = false})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Stack(
      alignment: Alignment.topRight,
      fit: StackFit.loose,
      children: [
        image != null
            ? GestureDetector(
                onTap: previewOnTap,
                child: Container(
                  height: height ?? 140.h,
                  width: width ?? 175.w,
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(kBorderRadius8),
                    image: DecorationImage(image: FileImage(File(image!.path)), fit: BoxFit.cover),
                  ),
                ),
              )
            : GestureDetector(
                onTap: previewOnTap,
                child: forMeeting == true
                    ? ClipRRect(
                        borderRadius: BorderRadius.circular(kBorderRadius8),
                        child: CustomCachedNetworkImage(
                          height: height ?? 140.h,
                          width: width ?? 175.w,
                          imgUrl: addBaseUrlToImagePath(networkImagePath),
                          boxFit: BoxFit.cover,
                        ),
                      )
                    : Container(
                        height: height ?? 140.h,
                        width: width ?? 175.w,
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(kBorderRadius8),
                          image: DecorationImage(
                              image: NetworkImage(addBaseUrlToImagePath(networkImagePath)),
                              fit: BoxFit.cover),
                        ),
                      ),
              ),
        GetBuilder<HomeController>(builder: (homeController) {
          return Padding(
            padding: EdgeInsets.all(8.h),
            child: CommonIconButton(
                svg: showDownload! ? AppAssets.download : AppAssets.delete,
                boxShape: BoxShape.circle,
                fillColor: showDownload! ? AppColors.primary100 : AppColors.statesError100,
                onTap: onTap ?? () {}),
          );
        }),
      ],
    );
  }
}
