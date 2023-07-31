import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/local/add_party/add_party_model.dart';

class PartyController extends GetxController with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  RxInt currentStep = 1.obs;
  Rx<AddPartyModel> addParty = AddPartyModel().obs;

  @override
  void onInit() {
    tabController = TabController(length: 3, vsync: this);
    super.onInit();
  }

  String? checkForAddPoliticianButtonState() {
    if (currentStep.value == 1 || currentStep.value == 2) {
      return AppTexts.next;
    } else if (currentStep.value == 3) {
      if (addParty.value.manifesto == null) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 4) {
      if (addParty.value.coverPhoto == null && addParty.value.profilePhoto == null) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 5) {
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
}
