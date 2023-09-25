import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/app_text_style.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';
import 'package:select_elect/screens/components/add_more_widget.dart';
import 'package:select_elect/screens/components/appbar/common_appbar.dart';
import 'package:select_elect/screens/components/spacers/spacer.dart';
import 'package:select_elect/screens/politicians/add_politician_forms/add_volunteer_experience_form.dart';
import 'package:select_elect/screens/politicians/components/add_detail_placeholder.dart';
import 'package:select_elect/screens/politicians/experiences_listing_items/added_volunteer_exp_item.dart';
import 'package:select_elect/utils/util.dart';

class VolunteerExperienceScreen extends StatelessWidget {
  final bool? showAppBar;

  const VolunteerExperienceScreen({super.key, this.showAppBar = true});

  @override
  Widget build(BuildContext context) {
    return GetBuilder<PoliticianController>(builder: (politiciansController) {
      return Scaffold(
        backgroundColor: AppColors.background,
        appBar: showAppBar == true
            ? customAppBar(
                onLeadingTap: () {
                  if (politiciansController
                          .localPoliticianModel.value.isAddingVolunteerExp ==
                      true) {
                    politiciansController.localPoliticianModel.value
                        .isAddingVolunteerExp = false;
                    politiciansController.update();
                  } else {
                    politiciansController.localPoliticianModel.value =
                        AddPoliticianMD();
                    politiciansController.localVolunteerExperienceModel.value =
                        VolunteerWorkExpModel();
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
                      AppTexts.volunteerWork,
                      style: AppTextStyle.headingsH5
                          .copyWith(fontSize: 24.sp, height: 1.6),
                    ),
                  ],
                ),
                WidgetSpacer(
                  height: 8.h,
                ),
                if (politiciansController
                        .localPoliticianModel.value.isAddingVolunteerExp ==
                    true)
                  const AddVolunteerExperienceForm()
                else if (politiciansController
                            .localPoliticianModel.value.volunteerWorks !=
                        null &&
                    politiciansController.localPoliticianModel.value
                            .volunteerWorks?.isEmpty !=
                        true)
                  ListView.builder(
                      itemCount: (politiciansController.localPoliticianModel
                                  .value.volunteerWorks?.length ??
                              0) +
                          1,
                      shrinkWrap: true,
                      physics: const NeverScrollableScrollPhysics(),
                      itemBuilder: (context, index) {
                        if (index ==
                            politiciansController.localPoliticianModel.value
                                .volunteerWorks?.length) {
                          return AddMoreWidget(
                            title: AppTexts.addExperience,
                            onPressed: () {
                              politiciansController.localPoliticianModel.value
                                  .isAddingVolunteerExp = true;
                              politiciansController.update();
                            },
                          );
                        } else {
                          return AddedVolunteerExperienceItem(
                            showActions: true,
                            volunteerWorkExpModel: politiciansController
                                .localPoliticianModel
                                .value
                                .volunteerWorks![index],
                            removeOnTap: () {
                              Util.deletePoliticianPage(
                                  AppTexts.recordDeleteWaningHeading,
                                  "${politiciansController.localPoliticianModel.value.volunteerWorks![index].volunteerTitle} ${AppTexts.recordDeleteWaningDetail}",
                                  () {
                                Get.back();
                                politiciansController.deleteExperiencesRequest(
                                    "volunteer",
                                    politiciansController.localPoliticianModel
                                        .value.volunteerWorks![index].id!);
                              });
                            },
                            editOnTap: () {
                              log(jsonEncode(politiciansController
                                  .localPoliticianModel
                                  .value
                                  .volunteerWorks![index]
                                  .toJson()));
                              politiciansController
                                  .dataAssignmentToEditUpdateVolunteerExperience(
                                      politiciansController.localPoliticianModel
                                          .value.volunteerWorks![index]);
                            },
                          );
                        }
                      })
                else
                  AddDetailPlaceHolder(
                    onPressed: () {
                      politiciansController.localPoliticianModel.value
                          .isAddingVolunteerExp = true;
                      politiciansController.update();
                    },
                    title: AppTexts.addYourVolunteerExperience,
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
