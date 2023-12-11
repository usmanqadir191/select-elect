import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/campaign_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/campaign/add_campaign/campaign_detail.dart';
import 'package:select_elect/screens/campaign/add_campaign/upload_campaign_profile.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_stepper.dart';

class AddNewCampaign extends StatelessWidget {
  const AddNewCampaign({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<CampaignController>(builder: (campaignController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              onLeadingTap: () {
                if (campaignController.currentStep.value == 1) {
                  Get.back();
                } else {
                  campaignController
                      .updateStep(campaignController.currentStep.value - 1);
                }
              },
              showBackButton: true,
              centerTitle: false,
              actions: [
                Center(
                  child: Padding(
                    padding:
                        EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                    child: MainButton(
                        onTap: () async {
                          if (campaignController.checkForAddNewEvent() ==
                              AppTexts.next) {
                            if (campaignController.currentStep.value == 1) {
                              if (campaignController
                                  .validateCampaignDetailsForm()) {
                                campaignController.updateStep(
                                    campaignController.currentStep.value + 1);
                              }
                            }
                          } else {
                            Get.toNamed(routeCampaignCreatedSuccess);
                          }
                        },
                        padding: EdgeInsets.symmetric(
                            vertical: 6.h, horizontal: 12.w),
                        textColor: AppColors.white,
                        isActive: true,
                        titleStyle: AppTextStyle.bodySmallBold
                            .copyWith(color: AppColors.white),
                        title: campaignController.checkForAddNewEvent() ??
                            AppTexts.next),
                  ),
                )
              ]),
          body: SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: 10.h,
                ),
                CustomStepper(
                    totalSteps: 2,
                    currentStep: campaignController.currentStep.value),
                if (campaignController.currentStep.value == 1)
                  const Expanded(child: CampaignDetails())
                else if (campaignController.currentStep.value == 2)
                  const Expanded(child: UploadCampaignImages())
                else
                  const SizedBox()
              ],
            ),
          ));
    });
  }
}
