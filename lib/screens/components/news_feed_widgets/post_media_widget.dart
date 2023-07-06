import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/asset_names.dart';
import 'package:select_elect/screens/components/icon_image_component/image_component.dart';

class PostMediaWidget extends StatelessWidget {
  const PostMediaWidget({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(kBorderRadius8),
        child: Stack(
          alignment: Alignment.topRight,
          children: [
            SizedBox(
              width: 358.w,
              height: 160.h,
              child: PageView(
                controller: homeController.pageController,
                scrollDirection: Axis.horizontal,
                children: [
                  ImageDisplayComponent(
                    imagePath: AssetNames.postImage,
                    height: 160.h,
                    width: 358.w,
                    fit: BoxFit.cover,
                  ),
                  ImageDisplayComponent(
                    imagePath: AssetNames.postImage,
                    height: 160.h,
                    width: 358.w,
                    fit: BoxFit.cover,
                  ),
                  ImageDisplayComponent(
                    imagePath: AssetNames.postImage,
                    height: 160.h,
                    width: 358.w,
                    fit: BoxFit.cover,
                  ),
                  ImageDisplayComponent(
                    imagePath: AssetNames.postImage,
                    height: 160.h,
                    width: 358.w,
                    fit: BoxFit.cover,
                  ),
                ],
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
                    "1/4",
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
