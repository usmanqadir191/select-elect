import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/screens/components/add_more_widget.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/professional_experience.dart';
import 'package:select_elect/screens/politicians/add_politician_forms/add_professional_experience_form.dart';
import 'package:select_elect/screens/politicians/components/add_detail_placeholder.dart';
import 'package:select_elect/utils/util.dart';

class ProfessionalExperienceScreen extends StatelessWidget {
  final bool? showAppBar;

  const ProfessionalExperienceScreen({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                onLeadingTap: () {
                  if (politiciansController
                          .localPoliticianModel.value.isAddingProfessionalExp ==
                      true) {
                    politiciansController.localPoliticianModel.value
                        .isAddingProfessionalExp = false;
                    politiciansController.update();
                  } else {
                    politiciansController.localPoliticianModel.value =
                        AddPoliticianMD();
                    politiciansController.localProfessionalExperience.value =
                        ProfessionalExperienceModel();
                    politiciansController.update();
                    Get.back();
                  }
                },
                showBackButton: true,
                centerTitle: false,
                title: showAppBar == true
                    ? politiciansController.politicianDetail?.page?.displayName
                    : null)
            : null,
        body: Padding(
          padding: EdgeInsets.symmetric(horizontal: 20.w),
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                WidgetSpacer(
                  height: 8.h,
                ),
                Row(
                  mainAxisAlignment: MainAxisAlignment.start,
                  children: [
                    Text(
                      AppTexts.professionalExperience,
                      style: AppTextStyle.headingsH5
                          .copyWith(fontSize: 24.sp, height: 1.6),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 12.h,
                ),
                if (politiciansController.localPoliticianModel.value.isAddingProfessionalExp != true &&
                    politiciansController.localPoliticianModel.value
                            .professionalExperiences !=
                        null &&
                    politiciansController.localPoliticianModel.value
                            .professionalExperiences?.isEmpty !=
                        true)
                  ListView.builder(
                      itemCount: (politiciansController.localPoliticianModel
                                  .value.professionalExperiences?.length ??
                              0) +
                          1,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        if (index ==
                            politiciansController.localPoliticianModel.value
                                .professionalExperiences?.length) {
                          return AddMoreWidget(
                            title: AppTexts.addExperience,
                            onPressed: () {
                              politiciansController.localPoliticianModel.value
                                  .isAddingProfessionalExp = true;
                              politiciansController.localProfessionalExperience
                                  .value = ProfessionalExperienceModel();
                              politiciansController.update();
                            },
                          );
                        } else {
                          return ProfessionalExperienceAccordion(
                            showActions: true,
                            professionalExperience: politiciansController
                                .localPoliticianModel
                                .value
                                .professionalExperiences?[index],
                            removeOnTap: () {
                              Util.deletePoliticianPage(
                                  AppTexts.recordDeleteWaningHeading,
                                  "${politiciansController.localPoliticianModel.value.professionalExperiences![index].jobTitle!} ${AppTexts.recordDeleteWaningDetail}",
                                  () {
                                Get.back();
                                politiciansController.deleteExperiencesRequest(
                                    "professional",
                                    politiciansController
                                        .localPoliticianModel
                                        .value
                                        .professionalExperiences![index]
                                        .id!);
                              });
                            },
                            editOnTap: () {
                              politiciansController
                                  .dataAssignmentToEditUpdateProfessionalExperience(
                                      politiciansController
                                          .localPoliticianModel
                                          .value
                                          .professionalExperiences![index]);
                              politiciansController.update();
                            },
                          );
                        }
                      })
                else if (politiciansController
                        .localPoliticianModel.value.isAddingProfessionalExp ==
                    true)
                  const AddProfessionalExperienceForm()
                else
                  AddDetailPlaceHolder(
                    onPressed: () {
                      politiciansController.localPoliticianModel.value
                          .isAddingProfessionalExp = true;
                      politiciansController.update();
                    },
                    iconPath: AppAssets.add,
                    title: AppTexts.addYourWorkingExperience,
                  ),
                WidgetSpacer(
                  height: 40.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
