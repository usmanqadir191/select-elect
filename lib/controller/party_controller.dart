import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_county_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/model/local/add_party/add_party_model.dart';
import 'package:select_elect/model/local/add_party/party_contact_info_model.dart';
import 'package:select_elect/model/local/add_party/party_detail_model.dart';
import 'package:select_elect/repositories/meta_data_repository.dart';
import 'package:select_elect/repositories/party_repository.dart';
import 'package:select_elect/screens/party/add_party/new_Email.dart';
import 'package:select_elect/screens/party/add_party/new_phone_number.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';
import 'package:select_elect/utils/util.dart';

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

  Rx<int> currentStateId = 0.obs;

  ///form keys
  ///
  GlobalKey<FormState> partyDetailsFormKey = GlobalKey();
  GlobalKey<FormState> partyContactInfoFormKey = GlobalKey();

  ///global objects or variables which holds data that we are getting from APIs
  List<GlobalStateModel> states = [];
  List<GlobalCountyModel> selectedStateCounties = [];
  List<GlobalPartyLevelModel> partyLevels = [];
  List<String> ideology = [];

  @override
  void onInit() {
    // tabController = TabController(length: 3, vsync: this);
    tabController = isParty.isTrue
        ? TabController(length: 5, vsync: this)
        : TabController(length: 4, vsync: this);
    getPartyDetailsRelatedRequest();
    addNewEmailField();
    addNewPhoneField();
    super.onInit();
  }

  ///function to update selected state
  ///
  updateStateId(int stateId) {
    currentStateId.value = stateId;
    update();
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
  addUpPartyDetailsToLocal(dynamic value, PartyDetailEnums partyDetailEnum) {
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
        localAddParty.value.partyDetails?.state = value;
        update();
        break;
      case PartyDetailEnums.county:
        localAddParty.value.partyDetails?.county = value;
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
      dynamic value, PartyContactInfoEnums partyContactInfoEnum) {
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
        localAddParty.value.partyDetails?.state = value;
        update();
        break;
      case PartyContactInfoEnums.youtubeLink:
        localAddParty.value.partyDetails?.county = value;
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

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------PARTIES REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///API to get party detail related data
  ///
  getPartyDetailsRelatedRequest() async {
    try {
      GeneralResponseModel? generalResponseModel =
          await PartyRepository().getPartyDetailRelatedDataRepo();
      if (generalResponseModel?.status?.success == true) {
        ///parsing states data
        ///
        states = List<GlobalStateModel>.from(generalResponseModel
            ?.data['states']
            .map((e) => GlobalStateModel.fromJson(e))).toList();

        ///parsing party levels data
        ///
        partyLevels = List<GlobalPartyLevelModel>.from(generalResponseModel
            ?.data['levels']
            .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();

        ///parsing ideology data
        ///
        ideology = List<String>.from(
            generalResponseModel?.data['ideology'].map((e) => e)).toList();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          (generalResponseModel?.error?.isEmpty ?? true) &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("Exception in party related => ${e.toString()}");
    }
  }

  ///get counties from state id API request
  ///
  getCountiesOfAStateRequest(int stateId) async {
    Map<String, dynamic> queryParams = {
      "sortField": "created_at",
      "sortOrder": "Desc",
      "perPage": "100",
      "state_id": "$stateId"
    };
    GeneralResponseModel? generalResponseModel = await MetaDataRepository()
        .getCountiesOfAStateRepo(stateId.toString(), queryParams: queryParams);
    if (generalResponseModel?.status?.success == true) {
      selectedStateCounties = List<GlobalCountyModel>.from(generalResponseModel
          ?.data
          .map((e) => GlobalCountyModel.fromJson(e))).toList();
      localAddParty.value.partyDetails?.county = selectedStateCounties.first;
      update();
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
  }

  ///create party request
  ///
  Future<GeneralResponseModel?> createPartyRequest(
      AddPartyModel addPartyModel) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await PartyRepository().createPartyRepo(addPartyModel);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      localAddParty.value.partyDetails = PartyDetailModel();
      localAddParty.value.partyContactInfo = PartyContactInfoModel();
      localAddParty.value.is18YearsOld = false;
      localAddParty.value.isAmericanCitizen = false;
      Util.dismiss();
      updateStep(currentStep.value + 1);
      update();
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }
}
