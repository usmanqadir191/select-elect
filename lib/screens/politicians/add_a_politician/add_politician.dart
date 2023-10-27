import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/buttons/main_button.dart';
import 'package:select_elect/screens/components/custom_stepper.dart';
import 'package:select_elect/screens/politicians/add_a_politician/education_details_screen.dart';
import 'package:select_elect/screens/politicians/add_a_politician/introduce_a_candidate.dart';
import 'package:select_elect/screens/politicians/add_a_politician/political_experience.dart';
import 'package:select_elect/screens/politicians/add_a_politician/politician_name.dart';
import 'package:select_elect/screens/politicians/add_a_politician/politician_official_info.dart';
import 'package:select_elect/screens/politicians/add_a_politician/professional_experience.dart';
import 'package:select_elect/screens/politicians/add_a_politician/profile_cover_photo.dart';
import 'package:select_elect/screens/politicians/add_a_politician/volunteer_experience.dart';
import 'package:select_elect/screens/politicians/verification_documents_screen.dart';

class AddPolitician extends StatelessWidget {
  const AddPolitician({super.key});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansController) {
      return Scaffold(
          backgroundColor: AppColors.background,
          appBar: customAppBar(
              onLeadingTap: () {
                if (politiciansController.currentStep.value == 1 ||
                    politiciansController.currentStep.value == 3) {
                  if (politiciansController.currentStep.value == 1) {
                    politiciansController.updateStep(1);
                    Get.back();
                  } else {
                    if (politiciansController.currentStep.value == 3) {
                      if (politiciansController.localPoliticianModel.value
                              .isAddingPoliticalExperience ==
                          true) {
                        politiciansController.localPoliticianModel.value
                            .isAddingPoliticalExperience = false;
                        politiciansController.update();
                      } else {
                        politiciansController.updateStep(1);
                        Get.back();
                        Get.back();
                      }
                    } else {
                      politiciansController.updateStep(1);
                      Get.back();
                      Get.back();
                    }
                  }
                } else if (politiciansController.currentStep.value == 5) {
                  if (politiciansController
                          .localPoliticianModel.value.isAddingProfessionalExp ==
                      true) {
                    politiciansController.localPoliticianModel.value
                        .isAddingProfessionalExp = false;
                    politiciansController.update();
                  } else {
                    politiciansController.updateStep(
                        politiciansController.currentStep.value - 1);
                  }
                } else if (politiciansController.currentStep.value == 6) {
                  if (politiciansController
                          .localPoliticianModel.value.isAddingVolunteerExp ==
                      true) {
                    politiciansController.localPoliticianModel.value
                        .isAddingVolunteerExp = false;
                    politiciansController.update();
                  } else {
                    politiciansController.updateStep(
                        politiciansController.currentStep.value - 1);
                  }
                } else if (politiciansController.currentStep.value == 7) {
                  if (politiciansController
                          .localPoliticianModel.value.isAddingEducation ==
                      true) {
                    politiciansController
                        .localPoliticianModel.value.isAddingEducation = false;
                    politiciansController.update();
                  } else {
                    politiciansController.updateStep(
                        politiciansController.currentStep.value - 1);
                  }
                } else {
                  politiciansController
                      .updateStep(politiciansController.currentStep.value - 1);
                }
              },
              showBackButton: true,
              centerTitle: false,
              actions: [
                Padding(
                  padding:
                      EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
                  child: MainButton(
                      onTap: () async {
                        if (politiciansController
                                    .checkForAddPoliticianButtonState() ==
                                AppTexts.next ||
                            politiciansController
                                    .checkForAddPoliticianButtonState() ==
                                AppTexts.skip) {
                          if (politiciansController.currentStep.value == 1) {
                            if (politiciansController
                                .validatePoliticianNamesForm()) {
                              politiciansController.updateStep(
                                  politiciansController.currentStep.value + 1);
                            }
                          } else if (politiciansController.currentStep.value ==
                              2) {
                            Get.find<AppConfigController>()
                                .getConfigDataRequest(getFromServer: true);
                            if (politiciansController
                                .validatePoliticianOfficialInfoForm()) {
                              politiciansController.createPoliticianRequest(
                                  politiciansController
                                      .localPoliticianModel.value);
                            }
                          } else if (politiciansController.currentStep.value ==
                              8) {
                            if (politiciansController.localPoliticianModel.value
                                        .profilePhoto !=
                                    null ||
                                politiciansController.localPoliticianModel.value
                                        .coverPhoto !=
                                    null) {
                              log("in upload images function");
                              GeneralResponseModel? generalResponseModel =
                                  await politiciansController
                                      .uploadProfileAndBannerImagesRequest(
                                          politiciansController
                                              .localPoliticianModel.value,
                                          type: PageTypeEnums.Politician.name);
                              if (generalResponseModel?.status?.success ==
                                  true) {
                                politiciansController.updateStep(
                                    politiciansController.currentStep.value +
                                        1);
                              }
                            } else {
                              Get.find<AppConfigController>()
                                  .clearPositionsData();
                              politiciansController.updateStep(
                                  politiciansController.currentStep.value + 1);
                            }
                          } else {
                            Get.find<AppConfigController>()
                                .clearPositionsData();
                            politiciansController.updateStep(
                                politiciansController.currentStep.value + 1);
                          }
                        } else {
                          if (politiciansController
                                  .localVerificationModel.value.documentValue !=
                              null) {
                            if (politiciansController.localVerificationModel
                                        .value.documentType !=
                                    null ||
                                politiciansController.localVerificationModel
                                        .value.documentValue !=
                                    null) {
                              politiciansController
                                      .localVerificationModel.value.pageId =
                                  politiciansController.currentPageId.value;
                              politiciansController
                                  .addUpdateVerificationDocumentsRequest(
                                      politiciansController
                                          .localVerificationModel.value);
                            } else {
                              Get.find<AppConfigController>()
                                  .clearPositionsData();
                              politiciansController.updateStep(
                                  politiciansController.currentStep.value + 1);
                            }
                          } else {
                            Get.toNamed(routeAddPoliticianRequestSubmitted);
                          }
                        }
                      },
                      padding:
                          EdgeInsets.symmetric(vertical: 6.h, horizontal: 12.w),
                      textColor: AppColors.white,
                      isActive: true,
                      titleStyle: AppTextStyle.bodySmallBold
                          .copyWith(color: AppColors.white),
                      title: politiciansController
                              .checkForAddPoliticianButtonState() ??
                          AppTexts.next),
                )
              ]),
          body: SafeArea(
            child: Column(
              children: [
                SizedBox(
                  height: 10.h,
                ),
                CustomStepper(
                    totalSteps: 9,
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
                else if (politiciansController.currentStep.value == 3)
                  const Expanded(
                      child: PoliticalExperienceScreen(
                    showAppBar: false,
                  ))
                else if (politiciansController.currentStep.value == 4)
                  const Expanded(
                      child: IntroduceCandidate(
                    showAppBar: false,
                  ))
                else if (politiciansController.currentStep.value == 5)
                  const Expanded(
                      child: ProfessionalExperienceScreen(
                    showAppBar: false,
                  ))
                else if (politiciansController.currentStep.value == 6)
                  const Expanded(
                      child: VolunteerExperienceScreen(
                    showAppBar: false,
                  ))
                else if (politiciansController.currentStep.value == 7)
                  const Expanded(
                      child: EducationDetailsScreen(
                    showAppBar: false,
                  ))
                else if (politiciansController.currentStep.value == 8)
                  const Expanded(
                      child: ProfileAndCoverPhoto(
                    showAppBar: false,
                  ))
                else
                  const Expanded(
                      child: VerificationDocumentsScreen(
                    showAppBar: false,
                  )),
              ],
            ),
          ));
    });
  }
}
