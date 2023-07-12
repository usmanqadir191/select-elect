import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/profile_media.dart';

class UserMedia extends StatelessWidget {
  const UserMedia({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MediaPreviewController>(builder: (mediaPreviewCon) {
      return GridView.builder(
        shrinkWrap: true,
        physics: const NeverScrollableScrollPhysics(),
        gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
            mainAxisSpacing: 2.h,
            crossAxisSpacing: 2.w,
            maxCrossAxisExtent: 128.w,
            mainAxisExtent: 128.h),
        itemBuilder: (context, index) {
          return ProfileMediaWidget(
            onTap: () {
              if (index % 2 == 0) {
                Get.toNamed(routeImagePostPreview);
              } else {
                mediaPreviewCon.videoURL.value =
                    "http://commondatastorage.googleapis.com/gtv-videos-bucket/sample/BigBuckBunny.mp4";
                mediaPreviewCon.update();
                mediaPreviewCon.initializePlayer();
                Get.toNamed(routeVideoPostPreview);
              }
            },
            path: index % 2 == 0 ? AppAssets.postImage : AppAssets.postImage1,
            isVideo: index % 2 == 0 ? false : true,
          );
        },
        itemCount: 8,
      );
    });
  }
}
