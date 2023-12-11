import 'dart:developer';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_job_list_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/local/job_md/apply_job_model.dart';
import 'package:select_elect/model/local/job_md/create_job_model.dart';
import 'package:select_elect/model/local/job_md/job_search.dart';
import 'package:select_elect/repositories/job_repository.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class JobBoardController extends GetxController {
  JobBoardController({
    required this.isPrivate,
  });

  Rx<CreateJobModel> localCreateJob = CreateJobModel().obs;
  Rx<JobEducationMD> localJobEducation = JobEducationMD().obs;
  Rx<JobExperienceMd> localJobExperience = JobExperienceMd().obs;
  List<JobEducationMD> list = <JobEducationMD>[].obs;
  List<GlobalJobListingModel>? globalMyListOfJob;
  List<GlobalJobListingModel>? globalSearchJobList;
  GlobalJobListingModel? myJobDetail;
  Rx<ApplyJobModel> localApplyJob = ApplyJobModel().obs;
  JobRepository jobRepository = JobRepository();
  GlobalPaginationModel myJobPagination = GlobalPaginationModel();
  GlobalPaginationModel myJobSearchPagination = GlobalPaginationModel();
  TextEditingController jobExpiryAt = TextEditingController();
  ScrollController jobScrollController = ScrollController();
  ScrollController jobSearchScrollController = ScrollController();
  Rx<JobSearchModel> jobSearchModel = JobSearchModel().obs;
  List<GlobalCityModel> cityList = [];
  RxBool isLoading = false.obs;
  PageTypeEnums? pageEnum;
  String dateForApi = "";
  RxBool isPrivate = false.obs;

  @override
  void onInit() {
    if (isPrivate.isFalse) {
      getMyJobListing();
      addListenerToJobsScrolling();
      addListenerToJobsSearchScrolling();
    } else {
      getMyJobListing(
          userId: Get.find<PartyController>()
                  .myPartyDetails
                  ?.page
                  ?.user
                  ?.id
                  .toString() ??
              "");
      addListenerToJobsScrolling(
          userId: Get.find<PartyController>()
                  .myPartyDetails
                  ?.page
                  ?.user
                  ?.id
                  .toString() ??
              "");
      addListenerToJobsSearchScrolling(
          userId: Get.find<PartyController>()
                  .myPartyDetails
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
    log("in listener");
    jobScrollController.addListener(() {
      if (jobScrollController.position.maxScrollExtent ==
          jobScrollController.position.pixels) {
        if (myJobPagination.currentPage! < myJobPagination.lastPage!) {
          getMyJobListing(updatePage: true, userId: userId);
        }
      }
    });
  }

  /// Infinite scroll for search job
  addListenerToJobsSearchScrolling({String? userId}) {
    jobSearchScrollController.addListener(() {
      if (jobSearchScrollController.position.maxScrollExtent ==
          jobSearchScrollController.position.pixels) {
        if (myJobSearchPagination.currentPage! <
            myJobSearchPagination.lastPage!) {
          searchFromJobs(
            updatePage: true,
          );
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
        firstDate: DateTime.now(),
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

  updateIsLoading(bool value) {
    isLoading.value = value;
    update();
  }

/*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------JOBS REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///create Jobs

  Future<GeneralResponseModel?> createJobRequest(
    CreateJobModel createJobModel,
  ) async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel = await jobRepository.postNewJob(
      createJobModel,
      Get.find<PartyController>().myPartyDetails?.page?.user?.id.toString() ??
          "",
    );
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);

      GlobalJobListingModel? jobsModel =
          GlobalJobListingModel.fromJson(generalResponseModel.data);
      jobExpiryAt.clear();
      dateForApi = "";
      cityList = [];
      if (globalMyListOfJob == null) {
        globalMyListOfJob = [];
        globalMyListOfJob?.insert(0, jobsModel);
      } else {
        globalMyListOfJob?.insert(0, jobsModel);
      }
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
      if (updatePage == true) {
        myJobPagination.currentPage = myJobPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel =
          await jobRepository.getMyJobListing(
              queryParams: ApiHelper.getJobQueryParam(
        userId: userId,
        page: myJobPagination.currentPage,
        perPage: 5,
      ));
      if (generalResponseModel?.status?.success == true) {
        if (myJobPagination.currentPage == 1) {
          globalMyListOfJob = List<GlobalJobListingModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalJobListingModel.fromJson(e))).toList();
        } else {
          globalMyListOfJob ??= [];
          globalMyListOfJob?.addAll(List<GlobalJobListingModel>.from(
              generalResponseModel?.data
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
    update();
  }

  ///get job details
  getJobDetailRequest(int id) async {
    try {
      myJobDetail = null;
      update();
      GeneralResponseModel? generalResponseModel =
          await jobRepository.getJobDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        myJobDetail =
            GlobalJobListingModel.fromJson(generalResponseModel?.data ?? {});

        update();
        log(myJobDetail!.toJson().toString());
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        myJobDetail = GlobalJobListingModel();
        Util.showToast(
            generalResponseModel?.status?.message ?? "Here is an error");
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

  ///Job delete
  deleteJobRequest(int id) async {
    try {
      Util.showLoading(AppTexts.loading);
      GeneralResponseModel? generalResponseModel =
          await jobRepository.deleteJobRepo(id);
      if (generalResponseModel?.status?.success == true) {
        globalMyListOfJob?.removeWhere((element) => element.id == id);
        Util.dismiss();
        Get.back();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(
            generalResponseModel?.status?.message ?? "Here is an error");
        Util.dismiss();
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();

      log("exception in job detail request => ${e.toString()}");
    }
    update();
  }

  ///Job Search
  searchFromJobs({
    bool updatePage = false,
  }) async {
    try {
      // globalSearchJobList = null;
      // update();
      if (updatePage == true) {
        myJobSearchPagination.currentPage =
            myJobSearchPagination.currentPage! + 1;
      }
      if (checkIfAnyJobSearchFilterApplied() == true) {
        GeneralResponseModel? generalResponseModel =
            await jobRepository.getMyJobListing(
                queryParams: ApiHelper.getJobQueryParam(
          userId: isPrivate.isTrue
              ? Get.find<PartyController>()
                  .myPartyDetails
                  ?.page
                  ?.user
                  ?.id
                  .toString()
              : null,
          page: myJobSearchPagination.currentPage,
          perPage: 5,
          cityId: jobSearchModel.value.city,
          stateId: jobSearchModel.value.state,
          jobType: jobSearchModel.value.jobType,
          salaryType: jobSearchModel.value.salaryType,
          maxSalary: jobSearchModel.value.maxSalary,
          minSalary: jobSearchModel.value.minSalary,
          posterName: jobSearchModel.value.posterName,
          posterType: jobSearchModel.value.posterType,
          jobTitle: jobSearchModel.value.jobTitle,
        ));
        if (generalResponseModel?.status?.success == true) {
          if (myJobSearchPagination.currentPage == 1) {
            globalSearchJobList = List<GlobalJobListingModel>.from(
                generalResponseModel?.data
                    .map((e) => GlobalJobListingModel.fromJson(e))).toList();
          } else {
            globalMyListOfJob ??= [];
            globalSearchJobList?.addAll(List<GlobalJobListingModel>.from(
                generalResponseModel?.data
                    .map((e) => GlobalJobListingModel.fromJson(e))).toList());
          }
          if (generalResponseModel?.globalPaginationModel != null) {
            myJobSearchPagination =
                generalResponseModel!.globalPaginationModel!;
          }
          update();
        } else if (generalResponseModel?.status?.success == false &&
            generalResponseModel?.status?.message != null) {
          Util.showToast(generalResponseModel!.status!.message!);
        } else {
          Util.showToast(AppTexts.errorTryAGainLater);
        }
      }
    } catch (e) {
      log("exception in get search jobs => ${e.toString()}");
    }
    update();
  }

  bool checkIfAnyJobSearchFilterApplied() {
    if (jobSearchModel.value.state != null ||
        jobSearchModel.value.city != null ||
        jobSearchModel.value.jobType != null ||
        jobSearchModel.value.jobType != null ||
        jobSearchModel.value.minSalary != null ||
        jobSearchModel.value.minSalary != null ||
        jobSearchModel.value.posterType != null ||
        jobSearchModel.value.posterName != null ||
        jobSearchModel.value.jobTitle != null) {
      return true;
    } else {
      return false;
    }
  }

  updateCityList(List<GlobalCityModel> cities) {
    cityList = cities;
    update();
  }

  void clearJobSearch() {
    globalSearchJobList?.clear();
    myJobSearchPagination = GlobalPaginationModel();
    jobSearchScrollController = ScrollController();
    jobSearchModel.value = JobSearchModel();
    cityList = [];

    update();
  }
}
