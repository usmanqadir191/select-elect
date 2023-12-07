import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/campaign_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_campaign/campaign_detail_md.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/checkbox_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/util.dart';

class IntroduceCampaign extends StatelessWidget {
  const IntroduceCampaign({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CampaignController>(builder: (campaignController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
            showBackButton: true,
          ),
          body: ListView(
            scrollDirection: Axis.vertical,
            padding: EdgeInsets.symmetric(horizontal: 20.w, vertical: 12.h),
            children: [
              Text(
                AppTexts.createACampaign,
                style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp, height: 1.6),
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              Text(
                AppTexts.createCampaignGuideLine,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 16.sp, color: AppColors.generalSecondary, height: 1.5),
              ),
              WidgetSpacer(
                height: 20.h,
              ),
              if (Get.find<UserController>().userModel.value.dob == null ||
                  Get.find<UserController>().userModel.value.dob == "")
                Padding(
                  padding: EdgeInsets.only(top: 8.h, bottom: 8.h),
                  child: Row(
                    children: [
                      CommonCheckboxButton(
                        onTap: () {
                          campaignController.localAddCampaign.value.is18YearsOld =
                              !campaignController.localAddCampaign.value.is18YearsOld!;
                          campaignController.localAddCampaign.value.campaignDetailMD =
                              CampaignDetailMD();
                          campaignController.update();
                        },
                        svg: AppAssets.check,
                        showBorder:
                            campaignController.localAddCampaign.value.is18YearsOld!
                                ? false
                                : true,
                        fillColor: campaignController.localAddCampaign.value.is18YearsOld!
                            ? AppColors.primary
                            : AppColors.background,
                        boxShape: BoxShape.circle,
                        splashRadius: 20,
                        height: 24.h,
                        width: 24.w,
                      ),
                      WidgetSpacer(
                        width: 8.w,
                      ),
                      GestureDetector(
                        onTap: () {
                          campaignController.localAddCampaign.value.is18YearsOld =
                              !campaignController.localAddCampaign.value.is18YearsOld!;
                          campaignController.update();
                        },
                        child: Text(
                          AppTexts.iAm18Years,
                          style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                        ),
                      ),
                    ],
                  ),
                ),
              Padding(
                padding: EdgeInsets.only(top: 8.h, bottom: 4.h),
                child: Row(
                  children: [
                    CommonCheckboxButton(
                      onTap: () {
                        campaignController.localAddCampaign.value.isAmericanCitizen =
                            !campaignController.localAddCampaign.value.isAmericanCitizen!;
                        campaignController.update();
                      },
                      svg: AppAssets.check,
                      showBorder:
                          campaignController.localAddCampaign.value.isAmericanCitizen!
                              ? false
                              : true,
                      fillColor:
                          campaignController.localAddCampaign.value.isAmericanCitizen!
                              ? AppColors.primary
                              : AppColors.background,
                      boxShape: BoxShape.circle,
                      splashRadius: 20,
                      height: 24.h,
                      width: 24.w,
                    ),
                    WidgetSpacer(
                      width: 8.w,
                    ),
                    GestureDetector(
                      onTap: () {
                        campaignController.localAddCampaign.value.isAmericanCitizen =
                            !campaignController.localAddCampaign.value.isAmericanCitizen!;
                        campaignController.update();
                      },
                      child: Text(
                        AppTexts.usaCitizen,
                        style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                      ),
                    ),
                  ],
                ),
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              SizedBox(
                width: double.infinity,
                child: MainButton(
                  onTap: () {
                    if (campaignController.localAddCampaign.value.is18YearsOld! ||
                        (Get.find<UserController>().userModel.value.dob != null &&
                            Get.find<UserController>().userModel.value.dob != "")) {
                      if (campaignController.localAddCampaign.value.isAmericanCitizen!) {
                        campaignController.localAddCampaign.value.profilePhoto = null;
                        campaignController.localAddCampaign.value.coverPhoto = null;
                        // campaignController.localAddCampaign.value.currentPartyId = null;
                        // if (isParty == true) {
                        //   partyController.prefillPartyDetailFormDropdownFields();
                        // } else {
                        //   partyController.prefillOrganizationDetailFromDropdownFields();
                        // }
                        // partyController.prefillPartyDetailFormDropdownFields();
                        log("here q");
                        Get.toNamed(
                          routeAddNewCampaign,
                        );
                        //partyController.updateIsParty(isParty ?? true);
                      } else {
                        Util.showToast(AppTexts.citizenCheckMark);
                      }
                    } else {
                      Util.showToast(AppTexts.ageFactorCheckMark);
                    }
                  },
                  isActive: true,
                  title: AppTexts.getStarted,
                  textColor: AppColors.white,
                ),
              )
            ],
          ));
    });
  }
}
