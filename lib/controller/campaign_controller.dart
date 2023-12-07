import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/add_campaign/add_campaign_model.dart';
import 'package:select_elect/model/local/add_campaign/campaign_detail_md.dart';

class CampaignController extends GetxController {
  Rx<AddCampaignModel> localAddCampaign =
      AddCampaignModel(campaignDetailMD: CampaignDetailMD()).obs;
  ScrollController? scrollController = ScrollController();
  RxInt currentStep = 1.obs;
  RxBool isSeeMore = false.obs;
  GlobalKey<FormState> campaignDetailFormKey = GlobalKey();

  String? checkForAddNewEvent() {
    if (currentStep.value == 1) {
      return AppTexts.next;
    } else if (currentStep.value == 2) {
      return AppTexts.submit;
    }

    return null;
  }

  updateStep(int step) {
    if (step > 0 && step <= 2) {
      currentStep.value = step;
      update();
    }
  }

  bool validateCampaignDetailsForm() {
    if (campaignDetailFormKey.currentState!.validate()) {
      campaignDetailFormKey.currentState!.save();
      return true;
    } else {
      return false;
    }
  }

  updateCampaignAboutSeeMore(bool value) {
    isSeeMore.value = value;
    update();
  }

  addUpCampaignDetailToLocalModel(
      dynamic value, AddCampaignDetailEnum addCampaignDetailEnum) {
    switch (addCampaignDetailEnum) {
      case AddCampaignDetailEnum.campaignName:
        localAddCampaign.value.campaignDetailMD.name = value;
        update();
        break;
      case AddCampaignDetailEnum.email:
        localAddCampaign.value.campaignDetailMD.email = value;
        update();
        break;
      case AddCampaignDetailEnum.phoneNo:
        localAddCampaign.value.campaignDetailMD.phone = value;
        update();
        break;

      case AddCampaignDetailEnum.website:
        localAddCampaign.value.campaignDetailMD.website = value;
        update();
        break;
      case AddCampaignDetailEnum.bankAccount:
        localAddCampaign.value.campaignDetailMD.bankAccountNo = value;
        update();
        break;
      case AddCampaignDetailEnum.address:
        localAddCampaign.value.campaignDetailMD.address = value;
        update();
        break;
      case AddCampaignDetailEnum.about:
        localAddCampaign.value.campaignDetailMD.about = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $addCampaignDetailEnum----->");
        }
    }
  }
}
