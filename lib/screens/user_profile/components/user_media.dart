import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/screens/components/profile_media.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';
import 'package:select_elect/screens/politicians/components/no_politician_exists.dart';

class UserMedia extends StatelessWidget {
  const UserMedia({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MediaPreviewController>(builder: (mediaPreviewCon) {
      return GetBuilder<ProfileViewController>(
          builder: (profileViewController) {
        if (profileViewController.timelineListing == null) {
          return const Column(
            children: [
              Expanded(
                child: ListViewShimmer(
                  totalItems: 8,
                ),
              ),
            ],
          );
        } else if (profileViewController.timelineListing!.isEmpty) {
          return Column(
            children: [
              Expanded(
                  child: Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: const NoPoliticianExist(
                          title: "No data found",
                          subTitle: "There is nothing here",
                        ),
                      ))),
            ],
          );
        } else {
          return Column(
            children: [
              Expanded(
                child: GridView.builder(
                  controller: profileViewController.mediaScrollController,
                  physics: const ClampingScrollPhysics(),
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
                              "https://www.learningcontainer.com/wp-content/uploads/2020/05/sample-mp4-file.mp4";
                          mediaPreviewCon.update();
                          mediaPreviewCon.initializePlayer();
                          Get.toNamed(routeVideoPostPreview);
                        }
                      },
                      path:
                          profileViewController.mediaListing![index].mediaPath,
                      isVideo: false,
                    );
                  },
                  itemCount: profileViewController.mediaListing?.length ?? 0,
                ),
              ),
            ],
          );
        }
      });
    });
  }
}
