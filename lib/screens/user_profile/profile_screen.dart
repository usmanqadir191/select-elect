import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/user_profile/components/profile_guest_user.dart';
import 'package:select_elect/screens/user_profile/components/profile_icon_text.dart';
import 'package:select_elect/utils/util.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            children: [
              const ProfileGuestUser(),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<AuthApiController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(
                                  "Please login or create an account first to proceed");
                            } else if (Get.find<AuthApiController>()
                                .isLogin
                                .isTrue) {
                              Get.toNamed(routePoliticiansScreen);
                            }
                          },
                          svg: AppAssets.candidateSvg,
                          heading: AppTexts.politicians)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<AuthApiController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(
                                  "Please login or create an account first to proceed");
                            } else if (Get.find<AuthApiController>()
                                .isLogin
                                .isTrue) {
                              Get.toNamed(routeOrganizations, arguments: false);
                            }
                          },
                          svg: AppAssets.organizationSvg,
                          heading: AppTexts.organizations)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<AuthApiController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(
                                  "Please login or create an account first to proceed");
                            } else if (Get.find<AuthApiController>()
                                .isLogin
                                .isTrue) {
                              Get.toNamed(routeParties, arguments: true);
                            }
                          },
                          svg: AppAssets.partiesSvg,
                          heading: AppTexts.parties)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<AuthApiController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(
                                  "Please login or create an account first to proceed");
                            } else if (Get.find<AuthApiController>()
                                .isLogin
                                .isTrue) {
                              Get.toNamed(routeVendorScreen);
                            }
                          },
                          svg: AppAssets.vendorSvg,
                          heading: AppTexts.vendors)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {
                            if (Get.find<AuthApiController>().isGuest.isTrue) {
                              Util.showErrorSnackBar(
                                  "Please login or create an account first to proceed");
                            } else if (Get.find<AuthApiController>()
                                .isLogin
                                .isTrue) {
                              Get.toNamed(routeIssuesScreen);
                            }
                          },
                          svg: AppAssets.issuesSvg,
                          heading: AppTexts.issues)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {},
                          svg: AppAssets.settingsSvg,
                          heading: AppTexts.setting)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: Get.find<AuthApiController>().isGuest.isFalse
                          ? ProfileIconText(
                              onTap: () async {
                                Util.showLoading(AppTexts.pleaseWait);
                                await Get.find<AuthApiController>()
                                    .updateIsGuest(false);
                                await Get.find<AuthApiController>()
                                    .logoutLocally();
                                Get.offAllNamed(routeSplash);
                              },
                              svg: AppAssets.logoutSvg,
                              heading: AppTexts.logout)
                          : const SizedBox()),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  const Expanded(child: SizedBox())
                ],
              ),
              WidgetSpacer(
                height: 28.h,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
