import 'dart:developer';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class MeetingRepository extends ApiHelper {
  ///Get Meeting repo
  Future<GeneralResponseModel?> getMeetingListRepo(String id) async {
    try {
      dynamic resultData = await super.get("get meetings",
          Uri.parse("${super.getApiUrls()[getMeetings]!}/$id"), super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get meeting repo exception => ${e.toString()}");
      return null;
    }
  }

  ///remove Meeting repo
  Future<GeneralResponseModel?> removeMeetingListRepo(String id) async {
    try {
      dynamic resultData = await super.delete("remove meetings",
          Uri.parse("${super.getApiUrls()[removeMeetings]!}/$id"), super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("delete meeting repo exception => ${e.toString()}");
      return null;
    }
  }
}
