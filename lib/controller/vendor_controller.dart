import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/local/add_vendor/add_vendor_model.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';

class VendorController extends GetxController with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  RxInt currentStep = 1.obs;
  Rx<VerificationModel> verificationModel = VerificationModel().obs;
  Rx<AddVendorModel> addVendor = AddVendorModel().obs;
  ScrollController? scrollController = ScrollController();
  RxBool isAboutShowMore = false.obs;
  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);

    super.onInit();
  }

  updateStep(int step) {
    if (step > 0 && step <= 8) {
      currentStep.value = step;
      update();
    }
  }

  String? checkForAddVendorState() {
    if (currentStep.value == 1 || currentStep.value == 2) {
      return AppTexts.next;
    } else if (currentStep.value == 3) {
      if (addVendor.value.coverPhoto == null && addVendor.value.profilePhoto == null) {
        return AppTexts.skip;
      } else {
        return AppTexts.next;
      }
    } else if (currentStep.value == 4) {
      return AppTexts.submit;
    }

    return null;
  }

  updateIsAboutShowMore(bool value) {
    isAboutShowMore.value = value;
    update();
  }

  updateStatInfoTab(int index) {
    tabController!.index = index;
    update();
  }
}
