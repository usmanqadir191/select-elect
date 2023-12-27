import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/cache_network/common_cache_network_letter.dart';
import 'package:select_elect/screens/components/not_logged_in/not_logged_in_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/extra_function.dart';

class ProfileGuestUser extends StatelessWidget {
  const ProfileGuestUser({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<UserController>(builder: (userController) {
      return Container(
        width: double.infinity,
        decoration: BoxDecoration(
            color: AppColors.primary100,
            borderRadius: BorderRadius.circular(kBorderRadius8)),
        child: Column(
          children: [
            Get.find<UserController>().isGuest.isTrue
                ? const NotLoggedIn()
                : Padding(
                    padding: EdgeInsets.all(16.h),
                    child: Column(
                      children: [
                        ClipOval(
                            child: CommonCacheNetworkLetter(
                                imgUrl: userController
                                        .userModel.value.profileImage ??
                                    "",
                                errorImg: getFirstLetterOfNames(
                                    userController.userModel.value.firstName ??
                                        "",
                                    userController.userModel.value.lastName ??
                                        ""),
                                errorImageSize: 35.sp,
                                height: 100.h,
                                width: 100.h)),
                        WidgetSpacer(
                          height: 16.h,
                        ),
                        Text(
                          "${userController.userModel.value.firstName ?? ""} ${userController.userModel.value.lastName ?? ""}",
                          style: AppTextStyle.headingH6.copyWith(
                            fontSize: 20.sp,
                          ),
                          textAlign: TextAlign.center,
                        ),
                        WidgetSpacer(
                          height: 16.h,
                        ),
                        Row(
                          children: [
                            Expanded(
                              child: MainButton(
                                title: AppTexts.viewProfile,
                                isActive: true,
                                padding: EdgeInsets.symmetric(vertical: 10.h),
                                titleStyle: AppTextStyle.bodyNormalBold
                                    .copyWith(
                                        fontSize: 16.sp,
                                        color: AppColors.background),
                                onTap: () {
                                  Get.put(ProfileViewController());
                                  Get.find<ProfileViewController>()
                                      .goToUserDetailsScreen(
                                          Get.find<UserController>()
                                              .userModel
                                              .value,
                                          isPublicView: false);
                                },
                              ),
                            ),
                            WidgetSpacer(
                              width: 8.w,
                            ),
                            CommonIconButton(
                              svg: AppAssets.editSvg,
                              onTap: () {
                                Get.put(ProfileViewController());

                                Get.toNamed(routeEditUserProfile, arguments: 0);
                              },
                              fillColor: AppColors.white,
                              iconSize: 20.h,
                            ),
                          ],
                        )
                      ],
                    ),
                  )
          ],
        ),
      );
    });
  }
}
