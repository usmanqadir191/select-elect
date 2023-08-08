import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/local/add_party/add_party_model.dart';
import 'package:select_elect/screens/party/add_party/new_Email.dart';
import 'package:select_elect/screens/party/add_party/new_phone_number.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';

class PartyController extends GetxController with GetSingleTickerProviderStateMixin {
  TabController? tabController;
  RxInt currentStep = 1.obs;
  Rx<AddPartyModel> addParty = AddPartyModel().obs;
  Rx<VerificationModel> verificationModel = VerificationModel().obs;
  List<AddNewEmailField> emailLists = [];
  List<AddNewPhoneNumber> phoneList = [];
  RxBool partyISPublic = true.obs;
  ScrollController? scrollController = ScrollController();
  RxnInt selectIndex = RxnInt();
  RxnInt partyEndorsementIndex = RxnInt();
  RxBool isParty = true.obs;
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
    } else {
      if (currentStep.value == 1 || currentStep.value == 2) {
        return AppTexts.next;
      } else if (currentStep.value == 3) {
        if (addParty.value.coverPhoto == null && addParty.value.profilePhoto == null) {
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
}
