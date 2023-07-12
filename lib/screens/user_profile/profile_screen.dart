import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/controller/auth_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/user_profile/components/profile_guest_user.dart';
import 'package:select_elect/screens/user_profile/components/profile_icon_text.dart';
import 'package:select_elect/utils/extra_function.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context) {
    log(Get.find<AuthApiController>().isGuest.toString());
    return Scaffold(
      backgroundColor: AppColors.white,
      // appBar: customAppBar(),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: EdgeInsets.symmetric(horizontal: 16.w, vertical: 16.h),
          child: Column(
            children: [
              ProfileGuestUser(),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {},
                          svg: AppAssets.campaignSvg,
                          heading: AppTexts.campaign)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {},
                          svg: AppAssets.candidateSvg,
                          heading: AppTexts.candidates)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {},
                          svg: AppAssets.organizationSvg,
                          heading: AppTexts.organizations)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {},
                          svg: AppAssets.partiesSvg,
                          heading: AppTexts.parties)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {},
                          svg: AppAssets.vendorSvg,
                          heading: AppTexts.vendors)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {},
                          svg: AppAssets.issuesSvg,
                          heading: AppTexts.issues)),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  Expanded(
                      child: ProfileIconText(
                          onTap: () {},
                          svg: AppAssets.settingsSvg,
                          heading: AppTexts.setting)),
                  WidgetSpacer(
                    width: 16.w,
                  ),
                  Expanded(
                      child: Get.find<AuthApiController>().isGuest.isFalse
                          ? ProfileIconText(
                              onTap: () {
                                Get.find<AuthApiController>().updateIsGuest(false);
                                Get.offAllNamed(routeSplash);
                              },
                              svg: AppAssets.logoutSvg,
                              heading: AppTexts.logout)
                          : const SizedBox()),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }
}
