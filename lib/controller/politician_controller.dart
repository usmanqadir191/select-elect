import 'dart:developer';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';
import 'package:select_elect/model/local/admin_model.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';
import 'package:select_elect/utils/extra_function.dart';

class PoliticianController extends GetxController with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  Rx<AddPoliticianMD> addPolitician = AddPoliticianMD().obs;
  Rx<PoliticalExperienceModel> politicalExperience = PoliticalExperienceModel().obs;
  Rx<ProfessionalExperienceModel> professionalExperience =
      ProfessionalExperienceModel().obs;
  Rx<VolunteerWorkExpModel> volunteerExperienceModel = VolunteerWorkExpModel().obs;
  Rx<EducationModel> educationModel = EducationModel().obs;
  Rx<VerificationModel> verificationModel = VerificationModel().obs;
  RxInt currentStep = 1.obs;
  Rx<adminData> addAdmin = adminData(0, "", "").obs;
  RxBool isAdminSelect = false.obs;
  RxBool issueAdd = false.obs;
  RxString selectDateOfBirth = ''.obs;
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

  ///
  String? checkForAddPoliticianButtonState() {
    if (currentStep.value == 1 || currentStep.value == 2) {
      return AppTexts.next;
    } else if (currentStep.value == 3) {
      if (addPolitician.value.politicalExperiences == null ||
          addPolitician.value.politicalExperiences?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 4) {
      if (addPolitician.value.professionalExperiences == null ||
          addPolitician.value.professionalExperiences?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 5) {
      if (addPolitician.value.volunteerWorks == null ||
          addPolitician.value.volunteerWorks?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 6) {
      if (addPolitician.value.educations == null ||
          addPolitician.value.educations?.isEmpty == true) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 7) {
      if (addPolitician.value.coverPhoto == null &&
          addPolitician.value.profilePhoto == null) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 8) {
      return AppTexts.submit;
    }
    return null;
  }

  selectAddmin(adminData value) {
    addAdmin.value = value;
    update();
  }

  DateTime selectedDate = DateTime.now();
  Future<void> openCalender(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime.now(),
        lastDate: DateTime(2200),
        builder: (context, Widget? child) => Theme(
              data: calenderThemeData,
              child: child!,
            ));

    if (picked != null && picked != selectedDate) {
      selectedDate = picked;
      var parse = DateTime.parse(selectedDate.toString());
      log(parse.toString());

      selectDateOfBirth.value = formatDate(parse, [
        M,
        ' ',
        dd,
        ', ',
        yyyy,
      ]);
      update();
      log(selectDateOfBirth.value);
    }
  }
}
