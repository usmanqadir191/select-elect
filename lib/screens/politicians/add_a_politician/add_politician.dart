import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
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
      return PopScope(
        onPopInvoked: (value) => false,
        child: Scaffold(
            backgroundColor: AppColors.background,
            appBar: customAppBar(
                onLeadingTap: () {
                  politiciansController.createPoliticianLeadingOnTap();
                },
                showBackButton: true,
                centerTitle: false,
                actions: [
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 16.w),
                    child: Center(
                      child: MainButton(
                          onTap: politiciansController.createPoliticianOnTap,
                          textColor: AppColors.white,
                          isActive: true,
                          height: 36.h,
                          titleStyle: AppTextStyle.bodySmallBold.copyWith(color: AppColors.white),
                          title: politiciansController.checkForAddPoliticianButtonState() ??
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
                      totalSteps: 9, currentStep: politiciansController.currentStep.value),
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
            )),
      );
    });
  }
}
