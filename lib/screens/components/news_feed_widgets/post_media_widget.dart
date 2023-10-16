import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';

class PostMediaWidget extends StatelessWidget {
  final List<PostMedia> postMedia;
  final GlobalTimelineModel? globalTimelineModel;
  final PageTypeEnums? pageTypeEnums;

  const PostMediaWidget(
      {Key? key,
      required this.postMedia,
      this.globalTimelineModel,
      this.pageTypeEnums})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(kBorderRadius8),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            SizedBox(
              width: double.infinity,
              height: 160.h,
              child: PageView(
                controller: homeController.pageController,
                scrollDirection: Axis.horizontal,
                children: postMedia
                    .map((e) => ImageDisplayComponent(
                          onTap: () {
                            Get.put(MediaPreviewController());
                            Get.find<MediaPreviewController>()
                                .updateGlobalTimelineModel(
                                    globalTimelineModel!);
                            Get.find<MediaPreviewController>().update();
                            Get.toNamed(routeImagePostPreview);
                          },
                          imagePath: e.mediaPath ?? "",
                          height: 160.h,
                          width: 358.w,
                          fit: BoxFit.cover,
                          type: "network",
                        ))
                    .toList(),
                onPageChanged: (int page) {
                  if (pageTypeEnums == null) {
                    homeController.onPageViewChange(page, globalTimelineModel);
                  } else if (pageTypeEnums == PageTypeEnums.Politician) {
                    Get.find<PoliticianController>()
                        .onPageViewChange(page, globalTimelineModel);
                  } else if (pageTypeEnums == PageTypeEnums.Political_Party ||
                      pageTypeEnums == PageTypeEnums.Organization) {
                    Get.find<PartyController>()
                        .onPageViewChange(page, globalTimelineModel);

                    ///TODO of party and organization timeline media page view
                  } else if (pageTypeEnums == PageTypeEnums.Vendor) {
                    // Get.find<VendorController>()
                    //     .onPageViewChange(page, globalTimelineModel);  ///TODO of vendor timeline media page view
                  } else {
                    Get.find<ProfileViewController>()
                        .onPageViewChange(page, globalTimelineModel);
                  }
                },
              ),
            ),
            Padding(
              padding: EdgeInsets.all(8.0.h),
              child: Container(
                decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(400.r),
                    color: AppColors.generalPrimary),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8.w, vertical: 2.h),
                  child: Text(
                    "${globalTimelineModel?.currentVisibleMedia ?? 1}/${postMedia.length}",
                    style: AppTextStyle.captionMedium
                        .copyWith(fontSize: 12.sp, color: AppColors.white),
                  ),
                ),
              ),
            )
          ],
        ),
      );
    });
  }
}
