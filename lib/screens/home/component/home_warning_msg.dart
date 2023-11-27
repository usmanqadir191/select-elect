import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';

class HomeWarningMSG extends StatelessWidget {
  final String? secondaryText;
  final bool showSecondaryText;
  final Function()? closeOnTap;

  const HomeWarningMSG({
    super.key,
    this.secondaryText,
    required this.showSecondaryText,
    this.closeOnTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      color:
          showSecondaryText == false ? AppColors.stateWarning100 : AppColors.primary100,
      padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 12.h),
      child: Row(
        // mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SvgPicture.asset(
              showSecondaryText == false ? AppAssets.warning : AppAssets.info),
          WidgetSpacer(
            width: 12.w,
          ),
          Expanded(
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      showSecondaryText == false
                          ? AppTexts.verifyEmailAddress
                          : AppTexts.completeProfile,
                      style: AppTextStyle.bodyNormalBold.copyWith(
                          fontSize: 16.sp,
                          color: showSecondaryText == false
                              ? AppColors.stateWarning500
                              : AppColors.primary),
                    ),
                    WidgetSpacer(
                      height: 1.h,
                    ),
                    SizedBox(
                      width: showSecondaryText == false ? 280.w : null,
                      child: Text(
                        showSecondaryText == false
                            ? AppTexts.pleaseOpenLinkFromEmail
                            : AppTexts.addYourDetails,
                        style: AppTextStyle.bodyNormalRegular
                            .copyWith(fontSize: 14.sp, color: AppColors.generalPrimary),
                      ),
                    )
                  ],
                ),
                showSecondaryText == true
                    ? Row(
                        children: [
                          GestureDetector(
                            onTap: () {
                              Get.put(ProfileViewController());
                              // Get.find<ProfileViewController>().goToUserDetailsScreen(
                              //     Get.find<UserController>().userModel.value,
                              //     isPublicView: false);
                              Get.toNamed(routeEditUserProfile, arguments: 0);
                            },
                            child: Text(
                              AppTexts.goToProfile,
                              style: AppTextStyle.bodyNormalBold
                                  .copyWith(color: AppColors.primary700),
                            ),
                          ),
                          GestureDetector(
                            onTap: closeOnTap,
                            child: Container(
                              margin: EdgeInsets.only(left: 12.w),
                              child: SvgPicture.asset(
                                AppAssets.cross,
                              ),
                            ),
                          ),
                        ],
                      )
                    : const SizedBox(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
