import 'dart:developer';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_job_list_model.dart';
import 'package:select_elect/model/global/global_jobs_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/local/JobMd/apply_job_model.dart';
import 'package:select_elect/model/local/JobMd/create_job_model.dart';
import 'package:select_elect/model/local/JobMd/job_search.dart';
import 'package:select_elect/repositories/job_repository.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class JobBoardController extends GetxController {
  JobBoardController({required this.isPrivate});
  Rx<CreateJobModel> localCreateJob = CreateJobModel().obs;
  Rx<JobEducationMD> localJobEducation = JobEducationMD().obs;
  Rx<JobExperienceMd> localJobExperience = JobExperienceMd().obs;
  List<JobEducationMD> list = <JobEducationMD>[].obs;
  RxList<GlobalJobsModel> globalJobList = <GlobalJobsModel>[].obs;
  RxList<GlobalJobListingModel> globalMyListOfJob = <GlobalJobListingModel>[].obs;
  GlobalJobListingModel? myJobDetail;
  Rx<ApplyJobModel> localApplyJob = ApplyJobModel().obs;
  JobRepository jobRepository = JobRepository();
  GlobalPaginationModel myJobPagination = GlobalPaginationModel();
  TextEditingController jobExpiryAt = TextEditingController();
  ScrollController jobScrollController = ScrollController();
  Rx<JobSearchModel> jobSearchModel = JobSearchModel().obs;
  List<GlobalCityModel> cityList = [];

  String dateForApi = "";
  RxBool isPrivate = false.obs;
  @override
  void onInit() {
    if (isPrivate.isFalse) {
      getMyJobListing();
      addListenerToJobsScrolling();
    } else {
      getMyJobListing(
          userId: Get.find<PoliticianController>()
                  .myProfileDetails
                  ?.page
                  ?.user
                  ?.id
                  .toString() ??
              "");
      addListenerToJobsScrolling(
          userId: Get.find<PoliticianController>()
                  .myProfileDetails
                  ?.page
                  ?.user
                  ?.id
                  .toString() ??
              "");
    }
    super.onInit();
  }

  ///infinite Scroll - load date
  addListenerToJobsScrolling({String? userId}) {
    jobScrollController.addListener(() {
      if (jobScrollController.position.maxScrollExtent ==
          jobScrollController.position.pixels) {
        if (myJobPagination.currentPage! < myJobPagination.lastPage!) {
          getMyJobListing(updatePage: true, userId: userId);
        }
      }
    });
  }

  DateTime selectedDate = DateTime.now();
  addEducationToList() {
    list.add(JobEducationMD(
        startYear: "2016",
        endYear: "2019",
        iStillStudy: false,
        instituteName: "Yale",
        degreeName: "Lawyer"));
    update();
    localApplyJob.value.educationList = list;
    update();
  }

  Future<void> openCalender(BuildContext context) async {
    final DateTime? picked = await showDatePicker(
        context: context,
        initialDate: DateTime.now(),
        firstDate: DateTime(1930),
        lastDate: DateTime(2300),
        builder: (context, Widget? child) => Theme(
              data: calenderThemeData,
              child: child!,
            ));

    if (picked != null && picked != selectedDate) {
      String? formattedDate;
      String? toShow;
      selectedDate = picked;
      var parse = DateTime.parse(selectedDate.toString());

      formattedDate = formatDate(parse, [
        yyyy,
        '-',
        mm,
        '-',
        dd,
      ]);
      toShow = formatDate(parse, [
        dd,
        ' ',
        M,
        ',',
        ' ',
        yyyy,
      ]);
      jobExpiryAt.text = toShow;
      dateForApi = formattedDate;
      update();
    }
  }

  updateIsFromPrivate(bool va) {
    isPrivate.value = va;
    update();
  }

  findCityListFromState(String stateName) {}

/*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------JOBS REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///create Jobs
  ///
  Future<GeneralResponseModel?> createJobRequest(
      CreateJobModel createJobModel, String userId) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel =
        await jobRepository.postNewJob(createJobModel, userId);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);

      GlobalJobsModel? jobsModel = GlobalJobsModel.fromJson(generalResponseModel.data);
      jobExpiryAt.clear();
      dateForApi = "";
      globalJobList.insert(0, jobsModel);
      Util.dismiss();
      Navigator.of(Get.context!).pop();
      update();
    } else if (generalResponseModel?.status?.success == false &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }

  ///get post listing
  ///
  getMyJobListing({
    bool updatePage = false,
    String? userId,
  }) async {
    try {
      if (updatePage == true &&
          myJobPagination.currentPage! < myJobPagination.lastPage!) {
        myJobPagination.currentPage = myJobPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel = await jobRepository.getMyJobListing(
          queryParams: ApiHelper.getJobQueryParam(
        userId: userId,
        page: 1,
        perPage: 5,
      ));
      if (generalResponseModel?.status?.success == true) {
        if (myJobPagination.currentPage == 1) {
          globalMyListOfJob.value = List<GlobalJobListingModel>.from(generalResponseModel
              ?.data
              .map((e) => GlobalJobListingModel.fromJson(e))).toList();
          log("jobList${globalMyListOfJob.toString()}");
        } else {
          globalMyListOfJob.value = [];
          globalMyListOfJob.addAll(List<GlobalJobListingModel>.from(generalResponseModel
              ?.data
              .map((e) => GlobalJobListingModel.fromJson(e))).toList());
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          myJobPagination = generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get my jobs => ${e.toString()}");
    }
    globalMyListOfJob.value ??= <GlobalJobListingModel>[].obs;
    update();
  }

  ///get job details
  getJobDetailRequest(int id) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await jobRepository.getJobDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        myJobDetail = GlobalJobListingModel.fromJson(generalResponseModel?.data ?? {});

        update();
        log(myJobDetail!.toJson().toString());
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        myJobDetail = GlobalJobListingModel();
        Util.showToast(generalResponseModel?.status?.message ?? "Here is an error");
      } else {
        myJobDetail = GlobalJobListingModel();
        Util.showToast(AppTexts.errorTryAGainLater);
        update();
      }
    } catch (e) {
      log("exception in job detail request => ${e.toString()}");
      myJobDetail = GlobalJobListingModel();
    }
    update();
  }

  deleteJobRequest(int id) async {
    try {
      GeneralResponseModel? generalResponseModel = await jobRepository.deleteJobRepo(id);
      if (generalResponseModel?.status?.success == true) {
        globalMyListOfJob.removeWhere((element) => element.id == id);
        // myJobDetail.value =
        //     GlobalJobListingModel.fromJson(generalResponseModel?.data ?? {});
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel?.status?.message ?? "Here is an error");
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in job detail request => ${e.toString()}");
    }
    update();
  }
}
