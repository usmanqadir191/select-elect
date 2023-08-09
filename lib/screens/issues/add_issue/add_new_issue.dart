import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/media_preview_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_stepper.dart';
import 'package:select_elect/screens/issues/add_issue/issue_details.dart';
import 'package:select_elect/screens/issues/add_issue/issue_profile_image.dart';

import '../../vendor/add_vendor/vendor_details.dart';

class AddNewIssue extends StatelessWidget {
  const AddNewIssue({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<IssuesController>(builder: (issueController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              onLeadingTap: () {
                if (issueController.currentStep.value == 1) {
                  Get.back();
                } else {
                  issueController.updateStep(issueController.currentStep.value - 1);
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
                          if (issueController.checkForAddState() == AppTexts.next ||
                              issueController.checkForAddState() == AppTexts.skip) {
                            issueController
                                .updateStep(issueController.currentStep.value + 1);
                          } else {
                            Get.toNamed(routeAddNewIssueSuccess);
                          }
                        },
                        padding: EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
                        textColor: AppColors.white,
                        isActive: true,
                        titleStyle:
                            AppTextStyle.bodySmallBold.copyWith(color: AppColors.white),
                        title: issueController.checkForAddState() ?? AppTexts.next),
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
                      totalSteps: 2, currentStep: issueController.currentStep.value),
                  if (issueController.currentStep.value == 1)
                    const Expanded(
                        child: IssueDetailsScreen(
                      showAppBar: false,
                    ))
                  else if (issueController.currentStep.value == 2)
                    const Expanded(
                        child: UploadIssueImage(
                      showAppBar: false,
                    ))
                  else
                    const SizedBox()
                ],
              ),
            );
          }));
    });
  }
}
