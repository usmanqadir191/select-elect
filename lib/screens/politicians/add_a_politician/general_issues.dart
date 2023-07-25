import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/common_expandable/common_expandable.dart';
import 'package:select_elect/screens/politicians/components/position_comment.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PositionOnIssuesGeneral extends StatelessWidget {
  const PositionOnIssuesGeneral({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<HomeController>(builder: (homeController) {
      return ListView(
        children: [
          Container(
            margin: EdgeInsets.symmetric(vertical: 12.h, horizontal: 16.w),
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
            decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: AppColors.generalTertiary)),
            child: ListView.builder(
              itemCount: accordionHeading.length,
              shrinkWrap: true,
              physics: const ClampingScrollPhysics(),
              itemBuilder: (context, index) {
                return CommonExpandable(
                  isBgRequired: false,
                  padding: EdgeInsets.symmetric(vertical: 8.h),
                  onExpand: () {
                    homeController.isSocialOpen.value =
                        !homeController.isSocialOpen.value;
                    homeController.update();

                    log(Get.find<HomeController>().isSocialOpen.toString());
                  },
                  heading: accordionHeading[index],
                  svgImg: homeController.isSocialOpen.isTrue
                      ? AppAssets.angleUp
                      : AppAssets.angleDown,
                  expandData: homeController.isSocialOpen.isTrue
                      ? index == accordionHeading.length - 9
                          ? Padding(
                              padding: EdgeInsets.only(bottom: 16.h),
                              child: PositionComment(
                                comment:
                                    "Lorem ipsum dolor sit amet, consectetur adipiscing elit. Vivamus pulvinar nisl a felis scelerisque, vitae rhoncus magna ultrices. Vestibulum ullamcorper elementum lectus.",
                                editOnTap: () {},
                                removeOnTap: () {},
                              ),
                            )
                          : Material(
                              color: AppColors.white,
                              child: InkWell(
                                onTap: () {
                                  Util.addGeneralPositionComment(accordionHeading[index]);
                                },
                                child: Padding(
                                  padding: EdgeInsets.only(bottom: 16.h),
                                  child: Text(
                                    AppTexts.addInformation,
                                    style: AppTextStyle.bodyNormalBold
                                        .copyWith(color: AppColors.primary),
                                  ),
                                ),
                              ),
                            )
                      : SizedBox(),
                  showBorder: index == accordionHeading.length - 1 ? false : true,
                );
              },
            ),
          )
        ],
      );
    });
  }
}
