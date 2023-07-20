import 'package:flutter/material.dart';
import 'package:get/get.dart';

class PoliticianController extends GetxController
    with GetSingleTickerProviderStateMixin {
  TabController? tabController;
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
