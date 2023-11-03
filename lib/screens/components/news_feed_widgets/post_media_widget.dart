import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';

class PostMediaWidget extends StatelessWidget {
  final List<PostMedia> postMedia;
  final GlobalTimelineModel? globalTimelineModel;
  final Function(int page)? onPageChanged;
  final Function()? mediaOnTap;
  final double? height;
  final Alignment? counterAlignment;
  final int? currentMedia;
  final double? borderRadious;

  const PostMediaWidget(
      {Key? key,
      required this.postMedia,
      this.globalTimelineModel,
      this.onPageChanged,
      this.mediaOnTap,
      this.currentMedia,
      this.height,
      this.counterAlignment,
      this.borderRadious})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(borderRadious ?? kBorderRadius8),
        child: Stack(
          alignment: counterAlignment ?? Alignment.topRight,
          children: [
            Container(
              width: double.infinity,
              height: height ?? 170.h,
              color: AppColors.generalPlaceHolder,
              child: PageView(
                  controller: homeController.pageController,
                  scrollDirection: Axis.horizontal,
                  onPageChanged: onPageChanged,
                  children: postMedia
                      .map((e) => ImageDisplayComponent(
                            onTap: mediaOnTap,
                            imagePath: e.mediaPath ?? "",
                            height: 160.h,
                            width: 358.w,
                            fit: BoxFit.cover,
                            type: "network",
                          ))
                      .toList()),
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
                    currentMedia != null
                        ? "$currentMedia/${postMedia.length}"
                        : "${globalTimelineModel?.currentVisibleMedia ?? 1}/${postMedia.length}",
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
