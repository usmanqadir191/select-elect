import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/screens/components/buttons/main_button_with_icon.dart';
import 'package:select_elect/screens/components/expandable_general_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class UserStates extends StatelessWidget {
  final String politicianName, position;
  final String following, followers, endorsed, volunteered;
  final Function() followingOnTap, endorsedOnTap, volunteeredOnTap;

  const UserStates({
    super.key,
    required this.politicianName,
    required this.position,
    required this.following,
    required this.followers,
    required this.endorsed,
    required this.volunteered,
    required this.followingOnTap,
    required this.endorsedOnTap,
    required this.volunteeredOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserController>(builder: (userController) {
      return Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: Column(
              children: [
                Text(
                  position,
                  style: AppTextStyle.captionBold
                      .copyWith(fontSize: 12.sp, color: AppColors.primary),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
                Text(
                  politicianName,
                  style: AppTextStyle.headingH6.copyWith(
                    fontSize: 20.sp,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
          WidgetSpacer(
            height: 16.h,
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                GestureDetector(
                  onTap: () {
                    userController.updateTimelineInfoTab(0);
                    Get.toNamed(routeMyInfo);
                  },
                  child: Column(
                    children: [
                      Text(
                        followers,
                        style: AppTextStyle.bodyNormalBold
                            .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
                      ),
                      Text(
                        AppTexts.followers,
                        style: AppTextStyle.bodyNormalRegular
                            .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    userController.updateTimelineInfoTab(0);
                    Get.toNamed(routeMyInfo);
                  },
                  child: Column(
                    children: [
                      Text(
                        following,
                        style: AppTextStyle.bodyNormalBold
                            .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
                      ),
                      Text(
                        AppTexts.following,
                        style: AppTextStyle.bodyNormalRegular
                            .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    userController.updateTimelineInfoTab(1);
                    Get.toNamed(routeMyInfo);
                  },
                  child: Column(
                    children: [
                      Text(
                        endorsed,
                        style: AppTextStyle.bodyNormalBold
                            .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
                      ),
                      Text(
                        AppTexts.endorsed,
                        style: AppTextStyle.bodyNormalRegular
                            .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
                      ),
                    ],
                  ),
                ),
                GestureDetector(
                  onTap: () {
                    userController.updateTimelineInfoTab(2);
                    Get.toNamed(routeMyInfo);
                  },
                  child: Column(
                    children: [
                      Text(
                        volunteered,
                        style: AppTextStyle.bodyNormalBold
                            .copyWith(fontSize: 16.sp, color: AppColors.generalPrimary),
                      ),
                      Text(
                        AppTexts.volunteered,
                        style: AppTextStyle.bodyNormalRegular
                            .copyWith(fontSize: 12.sp, color: AppColors.generalSecondary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
            child: MainButtonWithIcon(
              onTap: () {
                ///TODO fo edit profile button of profile page
              },
              title: AppTexts.editProfile,
              iconPath: AppAssets.editSvg,
              isOutlined: true,
              isActive: true,
              isBefore: true,
              iconHeight: 15.94.h,
              iconWidth: 15.94.w,
              mainAxisAlignment: MainAxisAlignment.center,
            ),
          ),
          Padding(
            padding: EdgeInsets.symmetric(horizontal: 16.w),
            child: GetBuilder<UserController>(builder: (userController) {
              return Column(
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.start,
                    children: [
                      Text(
                        AppTexts.about,
                        style: AppTextStyle.bodyNormalBold.copyWith(fontSize: 16.sp),
                      )
                    ],
                  ),
                  GeneralExpandableText(
                    onTap: () {
                      userController.updateUserAboutSeeMore();
                    },
                    max: 0.205,
                    isExpanded: userController.isSeeMoreAbout.value,
                    text:
                        "is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president"
                        " from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009 Joseph Robinette Biden Jr. (/ˈbaɪdən/ (listen) BY-dən; born November 20, 1942) is an American politician who is the 46th and current president of the United States. A member of the Democratic Party, he previously served as the 47th vice president from 2009 to 2017 under President Barack Obama and represented Delaware in the United States Senate from 1973 to 2009.",
                  ),
                ],
              );
            }),
          )
        ],
      );
    });
  }
}
