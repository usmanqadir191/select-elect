import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/add_party/add_party_model.dart';
import 'package:select_elect/model/local/add_party/party_detail_model.dart';
import 'package:select_elect/screens/party/add_party/new_Email.dart';
import 'package:select_elect/screens/party/add_party/new_phone_number.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';

class PartyController extends GetxController
    with GetSingleTickerProviderStateMixin {
  ///locale objects and variables listing => we are using to handle user inputs and interactions with the system
  TabController? tabController;
  RxInt currentStep = 1.obs;
  Rx<AddPartyModel> localAddParty = AddPartyModel().obs;
  Rx<VerificationModel> verificationModel = VerificationModel().obs;
  List<AddNewEmailField> emailLists = [];
  List<AddNewPhoneNumber> phoneList = [];
  RxBool partyISPublic = true.obs;
  ScrollController? scrollController = ScrollController();
  RxnInt selectIndex = RxnInt();
  RxnInt partyEndorsementIndex = RxnInt();
  RxBool isParty = true.obs;

  ///form keys
  ///
  GlobalKey<FormState> partyDetailsFormKey = GlobalKey();
  GlobalKey<FormState> partyContactInfoFormKey = GlobalKey();

  @override
  void onInit() {
    // tabController = TabController(length: 3, vsync: this);
    tabController = isParty.isTrue
        ? TabController(length: 5, vsync: this)
        : TabController(length: 4, vsync: this);
    addNewEmailField();
    addNewPhoneField();
    super.onInit();
  }

  String? checkForAddPoliticianButtonState() {
    if (isParty.isTrue) {
      if (currentStep.value == 1 || currentStep.value == 2) {
        return AppTexts.next;
      } else if (currentStep.value == 3) {
        if (localAddParty.value.manifesto == null) {
          return AppTexts.skip;
        } else {
          return AppTexts.next;
        }
      } else if (currentStep.value == 4) {
        if (localAddParty.value.coverPhoto == null &&
            localAddParty.value.profilePhoto == null) {
          return AppTexts.skip;
        } else {
          return AppTexts.next;
        }
      } else if (currentStep.value == 5) {
        return AppTexts.submit;
      }
    } else {
      if (currentStep.value == 1 || currentStep.value == 2) {
        return AppTexts.next;
      } else if (currentStep.value == 3) {
        if (localAddParty.value.coverPhoto == null &&
            localAddParty.value.profilePhoto == null) {
          return AppTexts.skip;
        } else {
          return AppTexts.next;
        }
      } else if (currentStep.value == 4) {
        return AppTexts.submit;
      }
    }

    return null;
  }

  updateStep(int step) {
    if (step > 0 && step <= 8) {
      currentStep.value = step;
      update();
    }
  }

  void removeEmail(index) {
    emailLists.remove(index);
    update();
  }

  void addNewEmailField() {
    emailLists.add(AddNewEmailField(
      index: emailLists.length,
      removeCard: removeEmail,
    ));
    update();
  }

  void removePhone(index) {
    phoneList.remove(index);
    update();
  }

  void addNewPhoneField() {
    phoneList.add(AddNewPhoneNumber(
      index: phoneList.length,
      removeCard: removePhone,
    ));
    update();
  }

  updatePartyIsPublic(bool val) {
    partyISPublic.value = val;
    update();
  }

  updateSelectedIndexOnPartyView(int? val) {
    selectIndex.value = val;
    update();
  }

  updateSelectedIndexOnEndorse(int? val) {
    partyEndorsementIndex.value = val;
    update();
  }

  updateStatInfoTab(int index) {
    tabController!.index = index;
    update();
  }

  updateIsParty(bool value) {
    isParty.value = value;
    update();
  }

  ///save party details to locale model
  ///
  addUpPartyDetailsToLocal(String? value, PartyDetailEnums partyDetailEnum) {
    localAddParty.value.partyDetails ??= PartyDetailModel();
    log("value => $value");
    log("enum => $partyDetailEnum");
    switch (partyDetailEnum) {
      case PartyDetailEnums.name:
        localAddParty.value.partyDetails?.partyName = value;
        update();
        break;
      case PartyDetailEnums.partyLevel:
        localAddParty.value.partyDetails?.partyLevel = value;
        update();
        break;
      case PartyDetailEnums.affiliation:
        localAddParty.value.partyDetails?.affiliation = value;
        update();
        break;
      case PartyDetailEnums.stateName:
        localAddParty.value.partyDetails?.stateName = value;
        update();
        break;
      case PartyDetailEnums.countryName:
        localAddParty.value.partyDetails?.countryName = value;
        update();
        break;
      case PartyDetailEnums.about:
        localAddParty.value.partyDetails?.about = value;
        update();
        break;
      case PartyDetailEnums.partyPosition:
        localAddParty.value.partyDetails?.partyPosition = value;
        update();
        break;
      case PartyDetailEnums.ideology:
        localAddParty.value.partyDetails?.ideology = value;
        update();
        break;
      case PartyDetailEnums.spectrum:
        localAddParty.value.partyDetails?.spectrum = value;
        update();
        break;
      case PartyDetailEnums.missionStatement:
        localAddParty.value.partyDetails?.missionStatement = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $partyDetailEnum----->");
        }
    }
  }

  ///save party contact info to locale model
  ///
  addUpPartyContactInfoToLocal(
      String? value, PartyContactInfoEnums partyContactInfoEnum) {
    localAddParty.value.partyDetails ??= PartyDetailModel();
    log("value => $value");
    log("enum => $partyContactInfoEnum");
    switch (partyContactInfoEnum) {
      case PartyContactInfoEnums.officialWebsite:
        localAddParty.value.partyDetails?.partyName = value;
        update();
        break;
      case PartyContactInfoEnums.facebookLink:
        localAddParty.value.partyDetails?.partyLevel = value;
        update();
        break;
      case PartyContactInfoEnums.twitterLink:
        localAddParty.value.partyDetails?.affiliation = value;
        update();
        break;
      case PartyContactInfoEnums.linkedInLink:
        localAddParty.value.partyDetails?.stateName = value;
        update();
        break;
      case PartyContactInfoEnums.youtubeLink:
        localAddParty.value.partyDetails?.countryName = value;
        update();
        break;
      case PartyContactInfoEnums.email:
        localAddParty.value.partyDetails?.about = value;
        update();
        break;
      case PartyContactInfoEnums.phone:
        localAddParty.value.partyDetails?.partyPosition = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $partyContactInfoEnum----->");
        }
    }
  }

  ///validate party details form
  ///
  bool validatePartyDetailsForm() {
    if (partyDetailsFormKey.currentState!.validate()) {
      partyDetailsFormKey.currentState!.save();
      return true;
    } else {
      return false;
    }
  }

  ///validate party contact form
  ///
  bool validatePartyContactInfoForm() {
    if (partyContactInfoFormKey.currentState!.validate()) {
      partyContactInfoFormKey.currentState!.save();
      return true;
    } else {
      return false;
    }
  }
}
