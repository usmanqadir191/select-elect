import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/buttons/icon_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/not_logged_in/not_logged_in_widget.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class ProfileGuestUser extends StatelessWidget {
  const ProfileGuestUser({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      decoration: BoxDecoration(
          color: AppColors.primary100,
          borderRadius: BorderRadius.circular(kBorderRadius8)),
      child: Column(
        children: [
          Get.find<AuthApiController>().isGuest.isTrue
              ? const NotLoggedIn()
              : Padding(
                  padding: EdgeInsets.all(16.h),
                  child: Column(
                    children: [
                      ClipOval(
                        child: Image.asset(
                          AppAssets.userImage,
                          width: 80.w,
                          height: 80.w,
                          fit: BoxFit.cover,
                        ),
                      ),
                      WidgetSpacer(
                        height: 16.h,
                      ),
                      Text(
                        "${Get.find<AuthApiController>().userModel.value.firstName ?? ""} ${Get.find<AuthApiController>().userModel.value.lastName ?? ""}",
                        style: AppTextStyle.headingH6.copyWith(
                          fontSize: 20.sp,
                        ),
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
                                  .copyWith(fontSize: 16.sp, color: AppColors.background),
                              onTap: () {
                                Get.toNamed(routesUserProfile);
                              },
                            ),
                          ),
                          WidgetSpacer(
                            width: 8.w,
                          ),
                          CommonIconButton(
                            svg: AppAssets.editSvg,
                            onTap: () {
                              Get.toNamed(routeEditUserProfile);
                            },
                            fillColor: AppColors.white,
                          ),
                        ],
                      )
                    ],
                  ),
                )
        ],
      ),
    );
  }
}
