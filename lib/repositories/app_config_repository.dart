import 'dart:developer';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class AppConfigRepository extends ApiHelper {
  ///API function to get static config data of the
  ///app like states, levels and party affiliations
  ///
  Future<GeneralResponseModel?> getConfigDataRepo({Map<String, dynamic>? queryParams}) async {
    log("here");
    dynamic resultData =
        await super.get("app config", super.getApiUrls()[appConfig]!, super.defaultHeader);
    log("result-->${resultData.toString()}");
    return GeneralResponseModel.fromJson(resultData);
  }

  ///API function to get candidacy related data, mean and states
  ///and years having states enabled¬
  ///
  Future<GeneralResponseModel?> getCandidacyRelatedData({Map<String, dynamic>? queryParams}) async {
    dynamic resultData = await super.get(
        "candidacy related data", super.getApiUrls()[candidacyRelatedData]!, super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///API function to get positions with wrt params
  Future<GeneralResponseModel?> getPositionsRepo(
      int? levelId, stateId, countyId, cityId, String? year,
      {bool? withTree = false}) async {
    try {
      dynamic resultData = await super.get(
          "getPositions",
          super.getApiUrls()[getPositions]!.replace(
              queryParameters:
                  super.getPositionsParams(levelId, stateId, countyId, cityId, year, withTree)),
          null);
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in get positions repo => ${e.toString()}");
    }
    return null;
  }

  ///API function get App setting
  Future<GeneralResponseModel?> getAppSettingRepo() async {
    try {
      dynamic resultData = await super.get("getSetting", super.getApiUrls()[appSettings]!, null);
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in get app-setting repo => ${e.toString()}");
    }
    return null;
  }

  ///Get States Json
  Future<GeneralResponseModel?> getStateJsonRepo() async {
    try {
      dynamic resultData = await super.get("getStates", super.getApiUrls()[getStatesJson]!, null);

      return GeneralResponseModel(data: resultData, status: Status(success: true));
    } catch (e) {
      log("Exception in get states repo => ${e.toString()}");
    }
    return null;
  }
}
