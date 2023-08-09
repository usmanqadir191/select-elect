import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/checkbox_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/util.dart';

class IntroduceIssue extends StatelessWidget {
  const IntroduceIssue({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return GetBuilder<IssuesController>(builder: (issueController) {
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
                AppTexts.introVendor,
                style: AppTextStyle.headingsH5.copyWith(fontSize: 24.sp, height: 1.6),
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              Text(
                AppTexts.issueGuideLine,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 16.sp, color: AppColors.generalSecondary, height: 1.5),
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              Row(
                children: [
                  CommonCheckboxButton(
                    onTap: () {
                      issueController.addIssue.value.is18YearsOld =
                          !issueController.addIssue.value.is18YearsOld!;
                      issueController.update();
                    },
                    svg: AppAssets.check,
                    showBorder:
                        issueController.addIssue.value.is18YearsOld! ? false : true,
                    fillColor: issueController.addIssue.value.is18YearsOld!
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
                      issueController.addIssue.value.is18YearsOld =
                          !issueController.addIssue.value.is18YearsOld!;
                      issueController.update();
                    },
                    child: Text(
                      AppTexts.iAm18Years,
                      style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                    ),
                  ),
                ],
              ),
              WidgetSpacer(
                height: 16.h,
              ),
              Row(
                children: [
                  CommonCheckboxButton(
                    onTap: () {
                      issueController.addIssue.value.isAmericanCitizen =
                          !issueController.addIssue.value.isAmericanCitizen!;
                      issueController.update();
                    },
                    svg: AppAssets.check,
                    showBorder:
                        issueController.addIssue.value.isAmericanCitizen! ? false : true,
                    fillColor: issueController.addIssue.value.isAmericanCitizen!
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
                      issueController.addIssue.value.isAmericanCitizen =
                          !issueController.addIssue.value.isAmericanCitizen!;
                      issueController.update();
                    },
                    child: Text(
                      AppTexts.usaCitizen,
                      style: AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
                    ),
                  ),
                ],
              ),
              WidgetSpacer(
                height: 24.h,
              ),
              SizedBox(
                width: double.infinity,
                child: MainButton(
                  onTap: () {
                    if (issueController.addIssue.value.is18YearsOld!) {
                      if (issueController.addIssue.value.isAmericanCitizen!) {
                        Get.toNamed(routeAddNewIssue);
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
