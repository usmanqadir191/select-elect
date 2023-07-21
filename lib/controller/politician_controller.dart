import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';

class PoliticianController extends GetxController
    with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  Rx<AddPoliticianMD> addPolitician = AddPoliticianMD().obs;
  Rx<PoliticalExperienceModel> politicalExperience =
      PoliticalExperienceModel().obs;
  Rx<ProfessionalExperienceModel> professionalExperience =
      ProfessionalExperienceModel().obs;
  Rx<VolunteerWorkExpModel> volunteerExperienceModel =
      VolunteerWorkExpModel().obs;
  Rx<EducationModel> educationModel = EducationModel().obs;
  RxInt currentStep = 1.obs;

  RxString gender = "Male".obs;

  @override
  void onInit() {
    tabController = TabController(length: 3, vsync: this);
    super.onInit();
  }

  ///update current step
  ///
  updateStep(int step) {
    if (step > 0 && step <= 8) {
      currentStep.value = step;
      update();
    }
  }

  ///function to update GenderSelection
  ///
  updateGenderSelection(String value) {
    gender.value = value;
    update();
  }
}
