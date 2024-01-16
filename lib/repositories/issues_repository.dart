import 'dart:developer';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class IssuesRepository extends ApiHelper {
  ///
  ///API function to get general issues listing
  ///
  Future<GeneralResponseModel?> getIssuesListing({int? page = 1, int? perPage = 10}) async {
    try {
      dynamic resultData = await super
          .get("issuesListing", super.getApiUrls()[issuesListing]!, super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in get general issues listingrepo => ${e.toString()}");
      return null;
    }
  }

  ///
  ///API function to get general issue details
  ///
  Future<GeneralResponseModel?> getIssueDetailsRepo(int issueId) async {
    try {
      dynamic resultData = await super.get("issue detail",
          Uri.parse("${super.getApiUrls()[getIssueDetails]!}$issueId"), super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in get general issue detail repo => ${e.toString()}");
      return null;
    }
  }
}
