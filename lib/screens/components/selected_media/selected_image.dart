import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';

import '../buttons/icon_button.dart';

class ImageSelectedWidget extends StatelessWidget {
  final double? height;
  final double? width;
  final XFile image;
  final Function()? onTap;

  const ImageSelectedWidget(
      {Key? key, this.height, this.width, required this.image, this.onTap})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MediaPreviewController>(builder: (mediaPreviewCon) {
      return Stack(
        alignment: Alignment.topRight,
        children: [
          GestureDetector(
            onTap: () {
              mediaPreviewCon.updateFile(File(image.path));
              mediaPreviewCon.update();
              Get.toNamed(routeImagePreview);
            },
            child: Container(
              height: height ?? 140.h,
              width: width ?? 175.w,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(kBorderRadius8),
                image: DecorationImage(
                    image: FileImage(File(image.path)), fit: BoxFit.cover),
              ),
            ),
          ),
          GetBuilder<HomeController>(builder: (homeController) {
            return Padding(
              padding: EdgeInsets.all(8.h),
              child: CommonIconButton(
                height: 32.h,
                width: 32.w,
                svg: AppAssets.delete,
                boxShape: BoxShape.circle,
                fillColor: AppColors.statesError100,
                onTap: onTap ??
                    () {
                      homeController.createPostModel.value.postMedia!
                          .remove(image);
                      homeController.update();
                    },
              ),
            );
          }),
        ],
      );
    });
  }
}
