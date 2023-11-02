import 'dart:developer';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/JobMd/create_job_model.dart';

class JobRepository extends ApiHelper {
  ///post job
  Future<GeneralResponseModel?> postNewJob(
      CreateJobModel createJobModel, String userId) async {
    try {
      dynamic resultData = await super.post("create new Job",
          super.getApiUrls()[postJob]!, super.getAuthHeader(), <String, dynamic>{
        "title": createJobModel.jobTitle,
        "user_id": userId,
        "job_category": createJobModel.category,
        "job_type": createJobModel.jobType,
        "salary_type": createJobModel.salaryType,
        "description": createJobModel.jobDescription,
        "min_salary": createJobModel.minSalary,
        "max_salary": createJobModel.maxSalary,
        "city_id": createJobModel.city,
        "state_id": createJobModel.states,
        "email": createJobModel.email,
        "expiration_date": createJobModel.expiresAt
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("create/add job exception => ${e.toString()}");
      return null;
    }
  }

  ///get job listing
  Future<GeneralResponseModel?> getMyJobListing(
      {Map<String, dynamic>? queryParams = ApiHelper.jobQueryParams}) async {
    dynamic resultData = await super.get(
        "get my jobsList",
        super.getApiUrls()[getJobList]!.replace(queryParameters: queryParams),
        super.getAuthHeader());

    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///get job detail
  Future<GeneralResponseModel?> getJobDetailRepo(int id) async {
    try {
      dynamic resultData = await super.get("get jobs detail",
          Uri.parse("${super.getApiUrls()[getJobDetail]!}/$id"), super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get job detail exception => ${e.toString()}");
      return null;
    }
  }

  ///delete job
  Future<GeneralResponseModel?> deleteJobRepo(int id) async {
    try {
      dynamic resultData = await super.delete("delete job",
          Uri.parse("${super.getApiUrls()[deleteJob]!}/$id"), super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("delete job exception => ${e.toString()}");
      return null;
    }
  }
}
