import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/checkbox_button.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/utils/util.dart';

class IntroduceAPoliticianGuidelines extends StatelessWidget {
  const IntroduceAPoliticianGuidelines({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politicianController) {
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
                AppTexts.introducePolitician,
                style: AppTextStyle.headingsH5
                    .copyWith(fontSize: 24.sp, height: 1.6),
              ),
              WidgetSpacer(
                height: 8.h,
              ),
              Text(
                AppTexts.politicianIntroduceGuidelines,
                style: AppTextStyle.bodyNormalRegular.copyWith(
                    fontSize: 16.sp,
                    color: AppColors.generalSecondary,
                    height: 1.5),
              ),
              WidgetSpacer(
                height: 12.h,
              ),
              if (Get.find<UserController>().userModel.value.dob == null)
                Column(
                  children: [
                    Row(
                      children: [
                        CommonCheckboxButton(
                          onTap: () {
                            politicianController
                                    .localPoliticianModel.value.is18YearsOld =
                                !politicianController
                                    .localPoliticianModel.value.is18YearsOld!;
                            politicianController.update();
                          },
                          svg: AppAssets.check,
                          showBorder: politicianController
                                  .localPoliticianModel.value.is18YearsOld!
                              ? false
                              : true,
                          fillColor: politicianController
                                  .localPoliticianModel.value.is18YearsOld!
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
                            politicianController
                                    .localPoliticianModel.value.is18YearsOld =
                                !politicianController
                                    .localPoliticianModel.value.is18YearsOld!;
                            politicianController.update();
                          },
                          child: Text(
                            AppTexts.iAm18Years,
                            style: AppTextStyle.bodyNormalRegular
                                .copyWith(fontSize: 16),
                          ),
                        ),
                      ],
                    ),
                    WidgetSpacer(
                      height: 16.h,
                    ),
                  ],
                ),
              Row(
                children: [
                  CommonCheckboxButton(
                    onTap: () {
                      politicianController
                              .localPoliticianModel.value.isAmericanCitizen =
                          !politicianController
                              .localPoliticianModel.value.isAmericanCitizen!;
                      politicianController.update();
                    },
                    svg: AppAssets.check,
                    showBorder: politicianController
                            .localPoliticianModel.value.isAmericanCitizen!
                        ? false
                        : true,
                    fillColor: politicianController
                            .localPoliticianModel.value.isAmericanCitizen!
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
                      politicianController
                              .localPoliticianModel.value.isAmericanCitizen =
                          !politicianController
                              .localPoliticianModel.value.isAmericanCitizen!;
                      politicianController.update();
                    },
                    child: Text(
                      AppTexts.usaCitizen,
                      style:
                          AppTextStyle.bodyNormalRegular.copyWith(fontSize: 16),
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
                    if (politicianController
                            .localPoliticianModel.value.is18YearsOld! ||
                        (Get.find<UserController>().userModel.value.dob !=
                            null)) {
                      if (politicianController
                          .localPoliticianModel.value.isAmericanCitizen!) {
                        Get.find<AppConfigController>()
                            .getCandidacyRelatedData();
                        Get.find<AppConfigController>().clearPositionsData();
                        Get.toNamed(routeAddPolitician);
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
