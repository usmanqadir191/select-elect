import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:photo_view/photo_view.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';

class ImagePreviewScreen extends StatelessWidget {
  const ImagePreviewScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MediaPreviewController>(builder: (mediaPreviewCon) {
      print(mediaPreviewCon.file);
      print("mediaPreviewCon.file!.value.path");
      return Scaffold(
        appBar: customAppBar(
            showBackButton: true,
            backgroundColor: Colors.black,
            backIconColor: AppColors.background,
            actions: [
              GetBuilder<HomeController>(builder: (homeController) {
                return CommonIconButton(
                  svg: AppAssets.delete,
                  onTap: () {
                    homeController.createPostModel.value.postMedia!
                        .remove(XFile(mediaPreviewCon.file!.path));
                    homeController.update();
                    Get.back();
                  },
                  iconColor: AppColors.background,
                  showBorder: false,
                );
              })
            ]),
        backgroundColor: Colors.black,
        body: SizedBox(
            height: Get.height,
            width: Get.width,
            child: mediaPreviewCon.imageURL.value != ""
                ? PhotoView(
                    imageProvider: NetworkImage(mediaPreviewCon.imageURL.value),
                  )
                : mediaPreviewCon.file != null
                    ? PhotoView(
                        imageProvider: FileImage(mediaPreviewCon.file!),
                      )
                    : const SizedBox()),
      );
    });
  }
}
