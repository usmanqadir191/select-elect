import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';

class PostMediaWidget extends StatelessWidget {
  final List<PostMedia> postMedia;

  const PostMediaWidget({Key? key, required this.postMedia}) : super(key: key);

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
                          imagePath: e.mediaPath!,
                          height: 160.h,
                          width: 358.w,
                          fit: BoxFit.cover,
                          type: "network",
                        ))
                    .toList(),
                onPageChanged: (int page) {
                  homeController.onPageViewChange(page);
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
                    "${1}/${postMedia.length}",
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
