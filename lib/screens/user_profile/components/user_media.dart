import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/screens/components/no_data_exists.dart';
import 'package:select_elect/screens/components/profile_media.dart';
import 'package:select_elect/screens/components/shimmer/listview_shimmer.dart';

class UserMedia extends StatelessWidget {
  final int profileIndex;

  const UserMedia({Key? key, required this.profileIndex}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<MediaPreviewController>(builder: (mediaPreviewCon) {
      return GetBuilder<ProfileViewController>(
          builder: (profileViewController) {
        if (profileViewController
                .userProfileDetailsList[profileIndex].timelineListing ==
            null) {
          return const Column(
            children: [
              Expanded(
                child: ListViewShimmer(
                  totalItems: 8,
                ),
              ),
            ],
          );
        } else if (profileViewController
                .userProfileDetailsList[profileIndex].mediaListing!.isEmpty ??
            true) {
          return Column(
            children: [
              Expanded(
                  child: Align(
                      alignment: Alignment.center,
                      child: Padding(
                        padding: EdgeInsets.symmetric(horizontal: 16.w),
                        child: const NoDataFound(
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
                  controller: profileViewController
                      .userProfileDetailsList[profileIndex]
                      .mediaScrollController,
                  physics: const ClampingScrollPhysics(),
                  gridDelegate: SliverGridDelegateWithMaxCrossAxisExtent(
                      mainAxisSpacing: 2.h,
                      crossAxisSpacing: 2.w,
                      maxCrossAxisExtent: 128.w,
                      mainAxisExtent: 128.h),
                  itemBuilder: (context, index) {
                    return ProfileMediaWidget(
                      onTap: () {
                        Get.put(MediaPreviewController());
                        Get.find<MediaPreviewController>()
                            .getPostDetailsRequest(profileViewController
                                .userProfileDetailsList[profileIndex]
                                .mediaListing![index]
                                .mediaableId!);
                        Get.toNamed(routeImagePostPreview)?.then((value) {
                          if (Get.find<MediaPreviewController>()
                              .postDetailsListing
                              .isNotEmpty) {
                            Get.find<MediaPreviewController>()
                                .postDetailsListing
                                .removeLast();
                            if (Get.find<MediaPreviewController>()
                                .postDetailsListing
                                .isNotEmpty) {
                              Get.find<MediaPreviewController>()
                                      .globalTimelineModel =
                                  Get.find<MediaPreviewController>()
                                      .postDetailsListing
                                      .last;
                            }
                          }
                          Get.find<MediaPreviewController>().update();
                        });
                      },
                      path: profileViewController
                          .userProfileDetailsList[profileIndex]
                          .mediaListing![index]
                          .mediaPath,
                      isVideo: false,
                    );
                  },
                  itemCount: profileViewController
                          .userProfileDetailsList[profileIndex]
                          .mediaListing
                          ?.length ??
                      0,
                ),
              ),
            ],
          );
        }
      });
    });
  }
}
