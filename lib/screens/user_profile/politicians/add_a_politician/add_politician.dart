import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_stepper.dart';
import 'package:select_elect/screens/user_profile/politicians/add_a_politician/politician_name.dart';
import 'package:select_elect/screens/user_profile/politicians/add_a_politician/politician_official_info.dart';

class AddPolitician extends StatelessWidget {
  const AddPolitician({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              onLeadingTap: () {
                if (politiciansController.currentStep.value == 1) {
                  Get.back();
                } else {
                  politiciansController
                      .updateStep(politiciansController.currentStep.value - 1);
                }
              },
              showBackButton: true,
              centerTitle: false,
              actions: [
                Center(
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: 16.w,
                    ),
                    child: MainButton(
                        onTap: () {
                          politiciansController.updateStep(
                              politiciansController.currentStep.value + 1);
                        },
                        padding: EdgeInsets.symmetric(
                            vertical: 6.h, horizontal: 12.w),
                        textColor: AppColors.white,
                        isActive: true,
                        titleStyle: AppTextStyle.bodySmallBold
                            .copyWith(color: AppColors.white),
                        title: AppTexts.next),
                  ),
                )
              ]),
          body: GetBuilder<MediaPreviewController>(builder: (mediaPreviewCon) {
            return SafeArea(
              child: Column(
                children: [
                  SizedBox(
                    height: 10.h,
                  ),
                  CustomStepper(
                      totalSteps: 8,
                      currentStep: politiciansController.currentStep.value),
                  if (politiciansController.currentStep.value == 1)
                    const Expanded(
                        child: PoliticianName(
                      showAppBar: false,
                    ))
                  else if (politiciansController.currentStep.value == 2)
                    const Expanded(
                        child: PoliticianOfficialInfo(
                      showAppBar: false,
                    ))
                ],
              ),
            );
          }));
    });
  }
}
