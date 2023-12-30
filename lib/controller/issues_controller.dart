import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_issue_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/history_models/issue_detail_history_model.dart';
import 'package:select_elect/repositories/issues_repository.dart';
import 'package:select_elect/utils/util.dart';

class IssuesController extends GetxController
    with GetSingleTickerProviderStateMixin
    implements GetxService {
  RxInt selectIssueFilter = 0.obs;
  RxInt currentStep = 1.obs;
  TabController? tabController;
  ScrollController? scrollController = ScrollController();
  List<GlobalIssueModel>? issuesListing;
  List<IssueDetailHistoryModel> issueDetailsList = [];

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);
    Future.delayed(const Duration(seconds: 1), () {
      getIssuesListing();
    });
    super.onInit();
  }

  updateSelectIssueFilter(int val) {
    selectIssueFilter.value = val;
    update();
  }

  updateStatInfoTab(int index) {
    tabController!.index = index;
    update();
  }

  ///function to go to issue detail screen
  ///
  goToIssueDetailScreen(GlobalIssueModel globalIssueModel) {
    issueDetailsList.add(IssueDetailHistoryModel(
        index: issueDetailsList.length,
        issueDetails: globalIssueModel,
        issueTimelineScrollCon: ScrollController(),
        issueTimelinePagination: GlobalPaginationModel()));
    Get.toNamed(routeViewIssue, arguments: issueDetailsList.length - 1)!
        .then((value) {
      Future.delayed(const Duration(milliseconds: 500), () {
        issueDetailsList.removeLast();
        update();
      });
    });
    getIssueTimeline(globalIssueModel.page!.user!.id!, updatePage: false);
    addListenerToPoliticiansScrolling(
        issueDetailsList.length - 1, globalIssueModel.page!.user!.id!);
  }

  ///add listener to issue timeline listing
  ///
  addListenerToPoliticiansScrolling(int index, int issueId) {
    issueDetailsList[index].issueTimelineScrollCon.addListener(() {
      if (issueDetailsList[index]
              .issueTimelineScrollCon
              .position
              .maxScrollExtent ==
          issueDetailsList[index].issueTimelineScrollCon.position.pixels) {
        if (issueDetailsList[index].issueTimelinePagination.currentPage! <
            issueDetailsList[index].issueTimelinePagination.lastPage!) {
          getIssueTimeline(issueId, updatePage: true);
        }
      }
    });
  }

  ///get issue timeline listing
  ///
  getIssueTimeline(int userId, {bool? updatePage = false}) async {
    GeneralResponseModel? generalResponseModel = await Get.find<
            CommonApiController>()
        .getTimelineRequestForAllTypeOfPages(userId,
            pageNumber: updatePage!
                ? issueDetailsList.last.issueTimelinePagination.currentPage! + 1
                : issueDetailsList.last.issueTimelinePagination.currentPage!,
            issueId: userId);
    if (generalResponseModel?.status?.success == true) {
      if (updatePage) {
        issueDetailsList.last.issueTimeline ??= [];
        issueDetailsList.last.issueTimeline!.addAll(
            List<GlobalTimelineModel>.from(generalResponseModel?.data
                    .map((element) => GlobalTimelineModel.fromJson(element)))
                .toList());
      } else {
        issueDetailsList.last.issueTimeline = List<GlobalTimelineModel>.from(
                generalResponseModel?.data
                    .map((element) => GlobalTimelineModel.fromJson(element)))
            .toList();
        issueDetailsList.last.issueTimelinePagination =
            generalResponseModel!.globalPaginationModel!;
      }
    }
    issueDetailsList.last.issueTimeline ??= [];
    update();
  }

  ///get general issues listing
  ///
  Future<GeneralResponseModel?> getIssuesListing() async {
    try {
      GeneralResponseModel? generalResponseModel =
          await IssuesRepository().getIssuesListing();
      if (generalResponseModel?.status?.success == true) {
        issuesListing = List<GlobalIssueModel>.from(generalResponseModel?.data
            .map((e) => GlobalIssueModel.fromJson(e))).toList();
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in getting issues => ${e.toString()}");
    }
    issuesListing ??= [];
    return null;
  }
}
