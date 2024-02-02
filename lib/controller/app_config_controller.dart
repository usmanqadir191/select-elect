import 'dart:convert';
import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/helpers/hive_boxes.dart';
import 'package:select_elect/model/global/country_model.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_app_setting_model.dart';
import 'package:select_elect/model/global/global_category_model.dart';
import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_county_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_report_type_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/model/global/global_volunteer_work_type_md.dart';
import 'package:select_elect/repositories/app_config_repository.dart';
import 'package:select_elect/repositories/vendor_repository.dart';
import 'package:select_elect/utils/util.dart';

class AppConfigController extends GetxController implements GetxService {
  ///local objects or variables which only holds user inputs/interactions with the system
  Rx<int> currentStateId = 0.obs;

  ///global objects or variables which holds data that we are getting from server
  List<GlobalPartyLevelModel> organizationIdeology = [];
  List<GlobalStateModel> states = [];
  List<String> years = [];
  List<String> dbYears = [];
  List<String> positionsYears = [];
  List<GlobalStateModel> positionStates = [];
  List<CountryModel> countries = [];
  List<String> endYears = [];
  List<GlobalPartyLevelModel> organizationTypes = [];
  List<GlobalPartyLevelModel> levels = [];
  List<GlobalPartyLevelModel> partyAffiliations = [];
  List<GlobalPartyLevelModel> electionTypes = [];
  List<GlobalPartyLevelModel> volunteerTypes = [];
  List<GlobalPartyLevelModel> positions = [];
  List<GlobalPartyLevelModel> pageTypes = [];
  List<GlobalReportTypeModel> reportTypes = [];
  List<GlobalVolunteerWorkTypeModel> volunteerWorkTypeList = [];
  List<GlobalVolunteerWorkTypeModel> politicianWorkTypeList = [];
  List<GlobalVolunteerWorkTypeModel> partyWorkTypeList = [];
  List<GlobalVolunteerWorkTypeModel> organizationWorkTypeList = [];
  List<GlobalCategoryModel> eventCategoriesList = <GlobalCategoryModel>[];
  Map<dynamic, dynamic> jobCategoryType = {};
  Map<dynamic, dynamic> jobSalaryType = {};
  Map<dynamic, dynamic> jobTypes = {};
  List<GlobalAppSettingModel> appSettingList = [];
  RxString privacyPolicy = "".obs;
  RxString termCondition = "".obs;
  RxBool foregroundNotificationListenerCalled = false.obs;

  ///load years data from assets
  loadYearsJsonFile(BuildContext context) async {
    String data = await DefaultAssetBundle.of(context).loadString("assets/years_list/years.json");
    final jsonResult = jsonDecode(data);
    years = List<String>.from(jsonResult['years'].map((e) => e)).toList();
    getEndYearList(int.parse(years.first));
  }

  ///load years data from assets
  loadCountriesFromAssets(BuildContext context) async {
    String data =
        await DefaultAssetBundle.of(context).loadString("assets/countries_list/countries.json");
    final jsonResult = jsonDecode(data);
    countries = List<CountryModel>.from(jsonResult.map((e) => CountryModel.fromJson(e))).toList();
  }

  ///function to update selected state
  ///
  updateStateId(int stateId) {
    currentStateId.value = stateId;
    update();
  }

  ///function to get organization ideology object from ideology id
  ///
  GlobalPartyLevelModel? getOrganizationIdeologyFromId(int id) {
    for (GlobalPartyLevelModel ideology in organizationIdeology) {
      if (ideology.id == id) {
        return ideology;
      }
    }
    return null;
  }

  ///function to get ideology name from ideology id
  ///
  String? getIdeologyNameFromId(int id) {
    for (GlobalPartyLevelModel ideology in organizationIdeology) {
      if (ideology.id == id) {
        return ideology.name;
      }
    }
    return null;
  }

  ///get country code from dial code
  ///
  String? getCountryCodeFromDialCode(String dialCode) {
    for (CountryModel countryModel in countries) {
      if (countryModel.phoneCode == dialCode) {
        return countryModel.countryCode;
      }
    }
    return null;
  }

  ///function to get state object from state id
  ///
  GlobalStateModel? getStateObjectFromId(int id) {
    for (GlobalStateModel state in states) {
      if (state.id == id) {
        return state;
      }
    }
    return null;
  }

  GlobalCityModel? getCityObjectFromStateFromId(int statId, cityId) {
    for (GlobalStateModel state in states) {
      if (statId == state.id) {
        for (GlobalCityModel city in state.stateCities!) {
          if (city.id == cityId) {
            return city;
          }
        }
      }
    }
    return null;
  }

  ///function to get organization type object from type id
  ///
  GlobalPartyLevelModel? getOrganizationTypeFromId(int id) {
    for (GlobalPartyLevelModel type in organizationTypes) {
      if (type.id == id) {
        return type;
      }
    }
    return null;
  }

  ///function to get object of level from level id
  ///
  GlobalPartyLevelModel? getLevelObjectFromId(int id) {
    for (GlobalPartyLevelModel level in levels) {
      if (level.id == id) {
        return level;
      }
    }
    return null;
  }

  ///function to get object of party affiliation from id
  ///
  GlobalPartyLevelModel? getAffiliationObjectFromId(int id) {
    for (GlobalPartyLevelModel affiliation in partyAffiliations) {
      if (affiliation.id == id) {
        return affiliation;
      }
    }
    return null;
  }

  ///function to get object of election type from id
  ///
  GlobalPartyLevelModel? getElectionTypeObjectFromId(int id) {
    for (GlobalPartyLevelModel electionType in electionTypes) {
      if (electionType.id == id) {
        return electionType;
      }
    }
    return null;
  }

  GlobalPartyLevelModel? getPositionFromId(int id) {
    for (GlobalPartyLevelModel electionType in electionTypes) {
      if (electionType.id == id) {
        return electionType;
      }
    }
    return null;
  }

  ///function to get county object from state and county id
  ///
  GlobalCountyModel? getCountyObjectFromStateAndCountyId(int stateId, int countyId) {
    for (GlobalStateModel stateModel in states) {
      if (stateModel.id == stateId) {
        for (GlobalCountyModel countyModel in stateModel.stateCounties ?? []) {
          if (countyModel.id == countyId) {
            return countyModel;
          }
        }
      }
    }
    return null;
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
        return party.name.toString();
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

  ///function to get future years from start
  ///year to announce a candidate
  ///
  List<String> getFutureYearsStartingFromCurrentYear() {
    List<String> futureYears = [];
    for (String year in years) {
      if (int.parse(year) >= DateTime.now().year) {
        futureYears.add(year);
      }
    }
    return futureYears;
  }

  ///function to get future years from start
  ///year to announce a candidate from the list of db/system years
  ///
  List<String> getDBYearsStartingFromCurrentYear() {
    List<String> futureYears = [];
    for (String year in dbYears) {
      if (int.parse(year) >= DateTime.now().year) {
        futureYears.add(year);
      }
    }
    return futureYears;
  }

  ///function to clear positions
  ///data
  clearPositionsData() {
    positions = [];
    update();
  }

  ///get app config data request
  ///
  getConfigDataRequest({bool? getFromServer = false}) async {
    log("in config function");
    try {
      GeneralResponseModel? generalResponseModel;
      dynamic configData = await getAppConfigs();
      final configTimeBox = Boxes.getConfigTime();
      final DateTime? lastHitTime = await configTimeBox.get(AppTexts.configGetTime);
      if (configData != null &&
          configData != [] &&
          getFromServer == false &&
          (lastHitTime != null &&
              (DateTime.now().toUtc().toLocal().difference(lastHitTime.toLocal()).inHours <= 12))) {
        //log("message")
        generalResponseModel =
            GeneralResponseModel(status: Status(success: true), data: configData);
      } else {
        generalResponseModel = await AppConfigRepository().getConfigDataRepo();
        final appConfigTimeBox = Boxes.getConfigTime();
        appConfigTimeBox.put(AppTexts.configGetTime, DateTime.now().toUtc());
      }
      if (generalResponseModel?.status?.success == true) {
        final appConfigBox = Boxes.getConfig();
        dynamic generalDATA = generalResponseModel?.data;
        update();
        appConfigBox.put(AppTexts.appConfig, generalDATA);

        levels = List<GlobalPartyLevelModel>.from(
                generalResponseModel!.data['levels'].map((e) => GlobalPartyLevelModel.fromJson(e)))
            .toList();
        organizationIdeology = List<GlobalPartyLevelModel>.from(generalResponseModel
            .data['organizationIdeology']
            .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();

        dbYears =
            List<String>.from(generalResponseModel.data['years'].map((e) => e.toString())).toList();
        organizationTypes = List<GlobalPartyLevelModel>.from(generalResponseModel
            .data['organizationTypes']
            .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
        partyAffiliations = List<GlobalPartyLevelModel>.from(generalResponseModel
            .data['party_affiliations']
            .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
        electionTypes = List<GlobalPartyLevelModel>.from(generalResponseModel.data['election_types']
            .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
        pageTypes = List<GlobalPartyLevelModel>.from(generalResponseModel.data['page_types']
            .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
        // volunteerTypes = List<GlobalPartyLevelModel>.from(generalResponseModel
        //     .data['volunteer_work_types']
        //     .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
        // volunteerTypes.add(GlobalPartyLevelModel(id: -1, name: AppTexts.other));

        jobCategoryType = generalResponseModel.data['job_category_types'];
        jobSalaryType = generalResponseModel.data['job_salary_types'];
        jobTypes = generalResponseModel.data['job_types'];
        reportTypes = List<GlobalReportTypeModel>.from(generalResponseModel.data['report_issues']
            .map((e) => GlobalReportTypeModel.fromJson(e))).toList();
        reportTypes.add(
          GlobalReportTypeModel(title: AppTexts.other),
        );
        volunteerWorkTypeList = List<GlobalVolunteerWorkTypeModel>.from(generalResponseModel
            .data['volunteer_work_types']
            .map((e) => GlobalVolunteerWorkTypeModel.fromJson(e))).toList();
        update();
        if (volunteerWorkTypeList.isNotEmpty) {
          partyWorkTypeList = volunteerWorkTypeList
              .where((element) => element.type == VolunteerTypeEnums.party.name)
              .toList();
          organizationWorkTypeList = volunteerWorkTypeList
              .where((element) => element.type == VolunteerTypeEnums.organization.name)
              .toList();
          politicianWorkTypeList = volunteerWorkTypeList
              .where((element) => element.type == VolunteerTypeEnums.candidate.name)
              .toList();
          update();
        }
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

  ///APi function to get candidacy related data
  ///
  getCandidacyRelatedData() async {
    try {
      GeneralResponseModel? generalResponseModel;
      generalResponseModel = await AppConfigRepository().getCandidacyRelatedData();
      if (generalResponseModel?.status?.success == true) {
        positionsYears = List<String>.from(generalResponseModel!.data['years']
            .map((e) => GlobalPartyLevelModel.fromJson(e).name)).toList();
        positionStates = List<GlobalStateModel>.from(
            generalResponseModel.data['states'].map((e) => GlobalStateModel.fromJson(e))).toList();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          (generalResponseModel?.error?.isEmpty ?? true) &&
          generalResponseModel?.status?.message != null) {
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get candidacy => ${e.toString()}");
    }
    update();
  }

  ///get positions from server
  ///
  getPositionsRequest(int? levelId, stateId, countyId, cityId, String? year,
      {withTree = false}) async {
    try {
      GeneralResponseModel? generalResponseModel = await AppConfigRepository()
          .getPositionsRepo(levelId, stateId, countyId, cityId, year, withTree: withTree);
      if (generalResponseModel?.status?.success == true) {
        positions = List<GlobalPartyLevelModel>.from(
            generalResponseModel!.data.map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          (generalResponseModel?.error?.isEmpty ?? true) &&
          generalResponseModel?.status?.message != null) {
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get positions => ${e.toString()}");
    }
    update();
  }

  getAppSettingRequest() async {
    try {
      GeneralResponseModel? generalResponseModel = await AppConfigRepository().getAppSettingRepo();
      if (generalResponseModel?.status?.success == true) {
        appSettingList = List<GlobalAppSettingModel>.from(
            generalResponseModel!.data.map((e) => GlobalAppSettingModel.fromJson(e))).toList();
        update();

        if (appSettingList.isNotEmpty) {
          for (var element in appSettingList) {
            if (element.key == "privacy_policy") {
              privacyPolicy.value = element.value ?? "";
              update();
            }
          }
          for (var element in appSettingList) {
            if (element.key == "terms_conditions") {
              termCondition.value = element.value ?? "";
              update();
            }
          }
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          (generalResponseModel?.error?.isEmpty ?? true) &&
          generalResponseModel?.status?.message != null) {
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get app setting => ${e.toString()}");
    }
    update();
  }

  getStatesRequest({bool? getFromServer = false}) async {
    try {
      GeneralResponseModel? generalResponseModel;
      dynamic stateDataConfig = await getStateConfig();
      final configTimeBox = Boxes.getConfigTime();
      final DateTime? lastHitTime = await configTimeBox.get(AppTexts.configGetTime);
      if (stateDataConfig != null &&
          stateDataConfig != [] &&
          getFromServer == false &&
          (lastHitTime != null &&
              (DateTime.now().toUtc().toLocal().difference(lastHitTime.toLocal()).inHours <= 12))) {
        generalResponseModel =
            GeneralResponseModel(status: Status(success: true), data: stateDataConfig);
      } else {
        generalResponseModel = await AppConfigRepository().getStateJsonRepo();
        final appConfigTimeBox = Boxes.getConfigTime();
        appConfigTimeBox.put(AppTexts.configGetTime, DateTime.now().toUtc());
      }

      if (generalResponseModel?.status?.success == true) {
        final appConfigStateBox = Boxes.getConfigStates();
        appConfigStateBox.put(AppTexts.appConfigStates, generalResponseModel?.data);
        states = List<GlobalStateModel>.from(
            generalResponseModel?.data.map((e) => GlobalStateModel.fromJson(e))).toList();

        update();
      } else if (generalResponseModel?.status?.success == false &&
          (generalResponseModel?.error?.isEmpty ?? true) &&
          generalResponseModel?.status?.message != null) {
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get state  => ${e.toString()}");
    }
    update();
  }

  ///get app configs from local hive
  ///
  Future<dynamic> getAppConfigs() async {
    final appConfigBox = Boxes.getConfig();
    dynamic configData = await appConfigBox.get(AppTexts.appConfig);

    return configData;
  }

  ///get States data from local
  Future<dynamic> getStateConfig() async {
    final appConfigBox = Boxes.getConfigStates();
    dynamic configData = await appConfigBox.get(AppTexts.appConfigStates);
    if (kDebugMode) {
      print(configData);
    }
    return configData;
  }

  /// convert map to list
  List<String> covertMapIntoList() {
    List<dynamic> jobTypeList = jobTypes.values.toList();
    List<String> stringList = jobTypeList.map((item) => item.toString()).toList();

    return stringList;
  }

  getCityNameFromStateId(int stateId, int cityId) {
    for (GlobalStateModel stateModel in states) {
      if (stateModel.id == stateId) {
        for (GlobalCityModel cityModel in stateModel.stateCities ?? []) {
          if (cityModel.id == cityId) {
            return cityModel.name;
          }
        }
      }
    }
    return null;
  }

  getCityListFromStateId(
    String name,
  ) {
    for (GlobalStateModel stateModel in states) {
      if (stateModel.state == name) {
        return stateModel.stateCities ?? [];
        // for (GlobalCityModel cityModel in stateModel.stateCities ?? []) {
        //   if (cityModel. == name) {
        //     return cityModel.name;
        //   }
        // }
      }
    }
    return null;
  }

  ///Get categories
  ///
  ///Function to get categories listing from backend
  getAllCategoryApi() async {
    try {
      GeneralResponseModel? generalResponseModel =
          await VendorRepository().getCategoryRepo(CategoryType.event);
      if (generalResponseModel?.status?.success == true) {
        eventCategoriesList = List<GlobalCategoryModel>.from(
            generalResponseModel?.data.map((e) => GlobalCategoryModel.fromJson(e))).toList();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
      } else {}
    } catch (e) {
      log("exception in get event-categories => ${e.toString()}");
    }
    update();
  }

  updateForegroundNotificationListenerCalled(bool value) {
    foregroundNotificationListenerCalled.value = value;
    update();
  }
}
