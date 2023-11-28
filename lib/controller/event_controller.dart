import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';

class EventController extends GetxController {
  ScrollController? meetingProfileScrollController = ScrollController();
  RxInt currentStep = 1.obs;

  String? checkForAddNewEvent() {
    if (currentStep.value == 1 || currentStep.value == 2) {
      return AppTexts.next;
    } else if (currentStep.value == 3) {
      return AppTexts.submit;
    }

    return null;
  }

  updateStep(int step) {
    if (step > 0 && step <= 8) {
      currentStep.value = step;
      update();
    }
  }

  bool validateEventDetailsForm() {
    return true;
    // if (vendorDetailsFormKey.currentState!.validate()) {
    //   vendorDetailsFormKey.currentState!.save();
    //   return true;
    // } else {
    //   return false;
    // }
  }
}
