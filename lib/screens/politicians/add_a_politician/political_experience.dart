import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/screens/components/add_more_widget.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/political_experience.dart';
import 'package:select_elect/screens/politicians/add_politician_forms/add_political_experience_form.dart';
import 'package:select_elect/screens/politicians/components/add_detail_placeholder.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class PoliticalExperienceScreen extends StatelessWidget {
  final bool? showAppBar;

  const PoliticalExperienceScreen({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                onLeadingTap: () {
                  if (politiciansController.localPoliticianModel.value
                          .isAddingPoliticalExperience ==
                      true) {
                    politiciansController.localPoliticianModel.value
                        .isAddingPoliticalExperience = false;
                    politiciansController.update();
                  } else {
                    politiciansController.localPoliticianModel.value =
                        AddPoliticianMD();
                    politiciansController.localPoliticalExperience.value =
                        PoliticalExperienceModel();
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
                      AppTexts.politicalExperience,
                      style: AppTextStyle.headingsH5
                          .copyWith(fontSize: 24.sp, height: 1.6),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                if (politiciansController.localPoliticianModel.value
                        .isAddingPoliticalExperience ==
                    true)
                  const AddPoliticalExperienceForm()
                else if (politiciansController
                            .localPoliticianModel.value.politicalExperiences !=
                        null &&
                    politiciansController.localPoliticianModel.value
                            .politicalExperiences?.isEmpty !=
                        true)
                  ListView.builder(
                      itemCount: (politiciansController.localPoliticianModel
                                  .value.politicalExperiences?.length ??
                              0) +
                          1,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        if (index ==
                            politiciansController.localPoliticianModel.value
                                .politicalExperiences?.length) {
                          return AddMoreWidget(
                            title: AppTexts.addExperience,
                            onPressed: () {
                              politiciansController.localPoliticianModel.value
                                  .isAddingPoliticalExperience = true;
                              politiciansController.localPoliticalExperience
                                  .value = PoliticalExperienceModel();
                              politiciansController.positionController.clear();
                              politiciansController.update();
                              politiciansController.update();
                            },
                          );
                        } else {
                          return PoliticalExperienceAccordion(
                            badge: getBadge(
                                politiciansController.localPoliticianModel.value
                                    .politicalExperiences![index].endYear!,
                                politiciansController
                                        .localPoliticianModel
                                        .value
                                        .politicalExperiences![index]
                                        .wasElected ??
                                    false),
                            showActions: true,
                            politicalExperienceModel: politiciansController
                                .localPoliticianModel
                                .value
                                .politicalExperiences![index],
                            removeOnTap: () {
                              Util.deletePoliticianPage(
                                  AppTexts.recordDeleteWaningHeading,
                                  "${politiciansController.localPoliticianModel.value.politicalExperiences![index].position?.positionName} ${AppTexts.recordDeleteWaningDetail}",
                                  () {
                                Get.back();
                                politiciansController.deleteExperiencesRequest(
                                    "political",
                                    politiciansController
                                        .localPoliticianModel
                                        .value
                                        .politicalExperiences![index]
                                        .id!);
                              });
                            },
                            editOnTap: () {
                              politiciansController
                                  .dataAssignmentToEditUpdatePoliticalExperience(
                                      politiciansController.localPoliticianModel
                                          .value.politicalExperiences![index]);
                            },
                          );
                        }
                      })
                else
                  AddDetailPlaceHolder(
                    onPressed: () {
                      politiciansController.localPoliticianModel.value
                          .isAddingPoliticalExperience = true;
                      politiciansController.update();
                    },
                    title: AppTexts.addPositions,
                  ),
                WidgetSpacer(
                  height: politiciansController.localPoliticianModel.value
                              .isAddingPoliticalExperience ==
                          true
                      ? 70.h
                      : 40.h,
                ),
              ],
            ),
          ),
        ),
      );
    });
  }
}
