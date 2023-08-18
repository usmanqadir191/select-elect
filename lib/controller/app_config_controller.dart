import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/hive_boxes.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/repositories/app_config_repository.dart';
import 'package:select_elect/utils/util.dart';

class AppConfigController extends GetxController implements GetxService {
  ///local objects or variables which only holds user inputs/interactions with the system
  Rx<int> currentStateId = 0.obs;

  ///global objects or variables which holds get that we are getting from server
  List<GlobalPartyLevelModel> organizationIdeology = [];
  List<GlobalStateModel> states = [];
  List<String> years = [];
  List<String> endYears = [];
  List<GlobalPartyLevelModel> organizationTypes = [];
  List<GlobalPartyLevelModel> levels = [];

  ///load countries data from assets
  loadCountriesJsonFile(BuildContext context) async {
    String data = await DefaultAssetBundle.of(context)
        .loadString("assets/countries_list/countries.json");
    final jsonResult = jsonDecode(data);
    years = List<String>.from(jsonResult['countries'].map((e) => e)).toList();
    print("countries => $jsonResult");
  }

  ///function to update selected state
  ///
  updateStateId(int stateId) {
    currentStateId.value = stateId;
    update();
  }

  getEndYearList(int startYear) {
    endYears = [];
    for (int i = 0; i < years.length; i++) {
      if (int.parse(years[i]) >= startYear) {
        endYears.add(years[i]);
      }
    }
    update();
  }

  ///function to get state name from state id
  ///
  getStateNameFromId(int id) {
    for (GlobalStateModel state in states) {
      if (state.id == id) {
        return state.state;
      }
    }
    return "";
  }

  ///check for is continue or completed
  ///
  checkForIsContinue(String year) {
    if (int.parse(year) >= DateTime.now().year) {
      return "Present";
    } else {
      return year;
    }
  }

  ///get counties from state id API request
  ///
  getConfigDataRequest() async {
    log("in config function");
    GeneralResponseModel? generalResponseModel =
        await AppConfigRepository().getConfigDataRepo();
    if (generalResponseModel?.status?.success == true) {
      final appConfigBox = Boxes.getConfig();
      appConfigBox.put(AppTexts.appConfig, generalResponseModel?.data);
      levels = List<GlobalPartyLevelModel>.from(generalResponseModel!
          .data['levels']
          .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
      organizationIdeology = List<GlobalPartyLevelModel>.from(
          generalResponseModel.data['organizationIdeology']
              .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
      organizationTypes = List<GlobalPartyLevelModel>.from(generalResponseModel
          .data['organizationTypes']
          .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
      states = List<GlobalStateModel>.from(generalResponseModel.data['states']
          .map((e) => GlobalStateModel.fromJson(e))).toList();
      update();
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
  }
}
