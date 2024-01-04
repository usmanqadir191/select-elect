import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';

import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/common_setting_list_tile.dart';
import 'package:select_elect/utils/util.dart';

class SettingScreen extends StatelessWidget {
  const SettingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: customAppBar(title: AppTexts.setting, centerTitle: false),
      body: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 16.w),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CommonSettingListTile(
                title: AppTexts.editProfile,
                iconUrl: AppAssets.editSvg,
                onTap: () {
                  Get.toNamed(routeEditUserProfile, arguments: 0);
                }),
            CommonSettingListTile(
                title: AppTexts.changePassword,
                iconUrl: AppAssets.unlockSvg,
                onTap: () {
                  Get.toNamed(routeChangePasswordScreen);
                }),
            CommonSettingListTile(
                title: AppTexts.privacyPolicy,
                iconUrl: AppAssets.privacySvg,
                onTap: () {
                  Get.toNamed(routePrivacyPolicy);
                }),
            CommonSettingListTile(
                title: AppTexts.termsAndConditions,
                iconUrl: AppAssets.termConditionSvg,
                onTap: () {
                  Get.toNamed(routeTermsCondition);
                }),
            CommonSettingListTile(
                title: AppTexts.deleteMyAccount,
                iconUrl: AppAssets.powerSvg,
                onTap: () {
                  Util().deactivateMyAccountDialog();
                }),
            CommonSettingListTile(
                title: AppTexts.contactUs,
                iconUrl: AppAssets.emailDarkSvg,
                onTap: () {
                  Util().contactUsDialog();
                }),
            CommonSettingListTile(
                title: AppTexts.reportAProblem,
                iconUrl: AppAssets.bugSvg,
                onTap: () {
                  Get.toNamed(routeReportAProblem);
                }),

            ///Todo - Delete my Account
            // CommonSettingListTile(
            //     title: AppTexts.deleteMyAccount,
            //     iconUrl: AppAssets.powerSvg,
            //     onTap: () {
            //       Get.toNamed(routeReportAProblem);
            //     }),
            CommonSettingListTile(
                title: AppTexts.logout,
                iconUrl: AppAssets.logoutIconSvg,
                onTap: () {
                  Util().logoutDialog();
                }),
          ],
        ),
      ),
    );
  }
}
