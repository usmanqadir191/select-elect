import 'dart:developer';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class HomeRepository extends ApiHelper {
  ///API function to get ballot details
  ///
  Future<GeneralResponseModel?> findYourBallotGetRepo(
      String address, String year) async {
    try {
      dynamic resultData = await super.get(
          "findYourBallot",
          super.getApiUrls()[findYourBallot]!.replace(
              queryParameters:
                  ApiHelper().getFindYourBallotParams(address, year)),
          super.defaultHeader);
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("find your ballot listing exception => ${e.toString()}");
      return null;
    }
  }

  ///API function to get ballot details
  ///
  Future<GeneralResponseModel?> compareRepoFunction(List<int> ids) async {
    try {
      dynamic resultData = await super.post(
          "comparePoliticians",
          super.getApiUrls()[compareCandidates]!,
          super.getAuthHeader(),
          <String, dynamic>{"ids": ids});
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get compare results repo exception => ${e.toString()}");
      return null;
    }
  }
}
