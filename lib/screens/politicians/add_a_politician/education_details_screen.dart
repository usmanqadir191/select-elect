import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/screens/components/add_more_widget.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/home_politician_profile/component/educational_achievement.dart';
import 'package:select_elect/screens/politicians/add_politician_forms/add_eductaion_form.dart';
import 'package:select_elect/screens/politicians/components/add_detail_placeholder.dart';
import 'package:select_elect/utils/util.dart';

class EducationDetailsScreen extends StatelessWidget {
  final bool? showAppBar;

  const EducationDetailsScreen({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                onLeadingTap: () {
                  if (politiciansController
                          .localPoliticianModel.value.isAddingEducation ==
                      true) {
                    politiciansController
                        .localPoliticianModel.value.isAddingEducation = false;
                    politiciansController.update();
                  } else {
                    politiciansController.localPoliticianModel.value =
                        AddPoliticianMD();
                    politiciansController.localEducationModel.value =
                        EducationModel();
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
                      AppTexts.education,
                      style: AppTextStyle.headingsH5
                          .copyWith(fontSize: 24.sp, height: 1.6),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                if (politiciansController
                        .localPoliticianModel.value.isAddingEducation ==
                    true)
                  const AddEducationForm()
                else if (politiciansController
                            .localPoliticianModel.value.educations !=
                        null &&
                    politiciansController
                            .localPoliticianModel.value.educations?.isEmpty !=
                        true)
                  ListView.builder(
                      itemCount: (politiciansController.localPoliticianModel
                                  .value.educations?.length ??
                              0) +
                          1,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        if (index ==
                            politiciansController.localPoliticianModel.value
                                .educations?.length) {
                          return AddMoreWidget(
                            title: AppTexts.addEducation,
                            onPressed: () {
                              politiciansController.localPoliticianModel.value
                                  .isAddingEducation = true;
                              politiciansController.update();
                            },
                          );
                        } else {
                          return EducationAchievement(
                            educationModel: politiciansController
                                .localPoliticianModel.value.educations?[index],
                            showActions: true,
                            removeOnTap: () {
                              Util.deletePoliticianPage(
                                  AppTexts.recordDeleteWaningHeading,
                                  "${politiciansController.localPoliticianModel.value.educations![index].degreeTitle} ${AppTexts.recordDeleteWaningDetail}",
                                  () {
                                Get.back();
                                politiciansController.deleteExperiencesRequest(
                                    "education",
                                    politiciansController.localPoliticianModel
                                        .value.educations![index].id!);
                              });
                            },
                            editOnTap: () {
                              politiciansController
                                  .dataAssignmentToEditUpdateEducationalRecord(
                                      politiciansController.localPoliticianModel
                                          .value.educations![index]);
                              politiciansController.update();
                            },
                          );
                        }
                      })
                else
                  AddDetailPlaceHolder(
                    onPressed: () {
                      politiciansController
                          .localPoliticianModel.value.isAddingEducation = true;
                      politiciansController.update();
                    },
                    title: AppTexts.addYourEducation,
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
