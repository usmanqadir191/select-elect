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

  ///global objects or variables which holds data that we are getting from server
  List<GlobalPartyLevelModel> organizationIdeology = [];
  List<GlobalStateModel> states = [];
  List<String> years = [];
  List<String> endYears = [];
  List<GlobalPartyLevelModel> organizationTypes = [];
  List<GlobalPartyLevelModel> levels = [];
  List<GlobalPartyLevelModel> partyAffiliations = [];
  List<GlobalPartyLevelModel> electionTypes = [];

  ///load countries data from assets
  loadCountriesJsonFile(BuildContext context) async {
    String data = await DefaultAssetBundle.of(context)
        .loadString("assets/years_list/years.json");
    final jsonResult = jsonDecode(data);
    years = List<String>.from(jsonResult['years'].map((e) => e)).toList();
    getEndYearList(int.parse(years.first));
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

  ///function to get party name from party id
  ///
  getPartyNameFromId(int id) {
    for (GlobalPartyLevelModel party in partyAffiliations) {
      if (party.id == id) {
        return party.name;
      }
    }
    return "";
  }

  ///function to get election type name from id
  ///
  getElectionNameFromId(int id) {
    for (GlobalPartyLevelModel election in electionTypes) {
      if (election.id == id) {
        return election.name;
      }
    }
    return "";
  }

  ///function to get start years till current year
  ///
  List<String> getStartYearsTillCurrentYear() {
    List<String> startYears = [];
    for (String year in years) {
      if (int.parse(year) <= DateTime.now().year) {
        startYears.add(year);
      }
    }
    return startYears;
  }

  ///get counties from state id API request
  ///
  getConfigDataRequest() async {
    log("in config function");
    try {
      GeneralResponseModel? generalResponseModel;
      Map<dynamic, dynamic>? configData = await getAppConfigs();
      if (configData != null) {
        generalResponseModel = GeneralResponseModel(
            status: Status(success: true), data: configData);
      } else {
        generalResponseModel = await AppConfigRepository().getConfigDataRepo();
      }
      if (generalResponseModel?.status?.success == true) {
        final appConfigBox = Boxes.getConfig();
        appConfigBox.put(AppTexts.appConfig, generalResponseModel?.data);
        levels = List<GlobalPartyLevelModel>.from(generalResponseModel!
            .data['levels']
            .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
        organizationIdeology = List<GlobalPartyLevelModel>.from(
            generalResponseModel.data['organizationIdeology']
                .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
        organizationTypes = List<GlobalPartyLevelModel>.from(
            generalResponseModel.data['organizationTypes']
                .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
        partyAffiliations = List<GlobalPartyLevelModel>.from(
            generalResponseModel.data['party_affiliations']
                .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
        electionTypes = List<GlobalPartyLevelModel>.from(generalResponseModel
            .data['election_types']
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
    } catch (e) {
      log("exception in app config => ${e.toString()}");
    }
  }

  ///get app configs from local hive
  ///
  Future<Map<dynamic, dynamic>?> getAppConfigs() async {
    final appConfigBox = Boxes.getConfig();
    Map<dynamic, dynamic>? configData =
        await appConfigBox.get(AppTexts.appConfig);
    log("config data from locale ${jsonEncode(configData)}");
    return configData;
  }
}
