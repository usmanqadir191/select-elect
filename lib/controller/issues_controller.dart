import 'dart:developer';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_issue_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/poll_answer_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/history_models/issue_detail_history_model.dart';
import 'package:select_elect/repositories/issues_repository.dart';
import 'package:select_elect/screens/home/polls/sampl_poll.dart';
import 'package:select_elect/utils/util.dart';

class IssuesController extends GetxController
    with GetSingleTickerProviderStateMixin
    implements GetxService {
  RxInt selectIssueFilter = 0.obs;
  RxInt currentStep = 1.obs;
  TabController? tabController;
  ScrollController? scrollController = ScrollController();
  List<GlobalIssueModel>? issuesListing;
  List<GlobalIssueModel> issuesDropDownListing = [];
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

  ///function to get issue name from issue id
  ///
  GlobalIssueModel? getIssueObjectFromIssueId(int id) {
    for (GlobalIssueModel issue in issuesListing ?? []) {
      if (issue.page?.user?.id == id) {
        return issue;
      }
    }
    return null;
  }

  ///function to get title for issue post
  ///
  String getTitleForIssuePost(UserGlobal user, int issueId) {
    List<GlobalIssueModel>? issueModels =
        issuesListing?.where((element) => element.page?.user?.id == user.id).toList();
    if ((issueModels?.isNotEmpty ?? false)) {
      return user.firstName!;
    } else {
      List<GlobalIssueModel>? issueModels =
          issuesListing?.where((element) => element.page?.user?.id == issueId).toList();
      if ((issueModels?.isNotEmpty ?? false)) {
        return issueModels!.first.title!;
      } else {
        return "";
      }
    }
  }

  ///function to decide either has to show created by or not
  ///
  bool isShowCreatedBy(int index, int issueId) {
    if (issueDetailsList.last.issueTimeline![index].user?.page != null &&
        issueDetailsList.last.issueTimeline![index].issueId != issueId) {
      return true;
    } else {
      return false;
    }
  }

  ///on page view change function
  ///
  onPageViewChange(int page, GlobalTimelineModel? globalTimelineModel) {
    int? index = issueDetailsList.last.issueTimeline!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != -1) {
      issueDetailsList.last.issueTimeline?[index].currentVisibleMedia = page + 1;
    }
    update();
  }

  ///function to go to issue detail screen
  ///
  goToIssueDetailScreen(int issueId) async {
    Util.showLoading(AppTexts.pleaseWait);
    GlobalIssueModel? issueDetails = await getGeneralIssueDetailRequest(issueId);
    Util.dismiss();
    if (issueDetails != null) {
      issueDetailsList.add(IssueDetailHistoryModel(
          index: issueDetailsList.length,
          issueDetails: issueDetails,
          issueTimelineScrollCon: ScrollController(),
          issueTimelinePagination: GlobalPaginationModel()));
      Get.toNamed(routeViewIssue, arguments: issueDetailsList.length - 1)!.then((value) {
        Future.delayed(const Duration(milliseconds: 500), () {
          issueDetailsList.removeLast();
          update();
        });
      });
      getIssueTimeline(issueDetails.page!.user!.id!, updatePage: false);
      addListenerToIssueTimelineScrolling(
          issueDetailsList.length - 1, issueDetails.page!.user!.id!);
    }
  }

  ///add listener to issue timeline listing
  ///
  addListenerToIssueTimelineScrolling(int index, int issueId) {
    issueDetailsList[index].issueTimelineScrollCon.addListener(() {
      if (issueDetailsList[index].issueTimelineScrollCon.position.maxScrollExtent ==
          issueDetailsList[index].issueTimelineScrollCon.position.pixels) {
        if (issueDetailsList[index].issueTimelinePagination.currentPage! <
            issueDetailsList[index].issueTimelinePagination.lastPage!) {
          getIssueTimeline(issueId,
              updatePage: true, sortingIndex: issueDetailsList[index].postFilterIndex);
        }
      }
    });
  }

  ///like/unlike an issue post
  ///
  likeUnlikeAPost(int postId, int index) async {
    GeneralResponseModel? response = issueDetailsList.last.issueTimeline![index].isLiked == true
        ? await Get.find<HomeController>()
            .unlikeAPost(issueDetailsList.last.issueTimeline![index].id!)
        : await Get.find<HomeController>()
            .likeAPost(issueDetailsList.last.issueTimeline![index].id!);
    if (response?.status?.success == true) {
      if (issueDetailsList.last.issueTimeline![index].isLiked == true) {
        issueDetailsList.last.issueTimeline![index].isLiked = false;
        issueDetailsList.last.issueTimeline![index].likesCount =
            issueDetailsList.last.issueTimeline![index].likesCount! - 1;
      } else {
        issueDetailsList.last.issueTimeline![index].isLiked = true;
        issueDetailsList.last.issueTimeline![index].likesCount =
            issueDetailsList.last.issueTimeline![index].likesCount! + 1;
      }
      update();
    }
  }

  ///like button On tap
  ///
  likeButtonOnTap() async {
    GeneralResponseModel? generalResponse = await Get.find<CommonApiController>().likeRequest(
        PageTypeEnums.Page.name,
        issueDetailsList.last.issueDetails!.page!.id!,
        Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      issueDetailsList.last.issueDetails?.page?.isLiked = true;
      issueDetailsList.last.issueDetails?.page?.likesCount =
          issueDetailsList.last.issueDetails?.page?.likesCount + 1;
      issuesListing?.every((element) {
        element.page?.isLiked = true;
        element.page?.likesCount = element.page?.likesCount + 1;
        return true;
      });
      update();
    }
  }

  ///unlike button On tap
  ///
  unlikeButtonOnTap() async {
    GeneralResponseModel? generalResponse = await Get.find<CommonApiController>().unlikeRequest(
        PageTypeEnums.Page.name,
        issueDetailsList.last.issueDetails!.page!.id!,
        Get.find<UserController>().userModel.value.id!);
    if (generalResponse?.status?.success == true) {
      issueDetailsList.last.issueDetails?.page?.isLiked = false;
      issueDetailsList.last.issueDetails?.page?.likesCount =
          issueDetailsList.last.issueDetails?.page?.likesCount - 1;
      issuesListing?.every((element) {
        element.page?.isLiked = false;
        element.page?.likesCount = element.page?.likesCount - 1;
        return true;
      });
      update();
    }
  }

  ///vote on an issue's timeline poll
  ///
  voteOnAnIssueTimelinePost(int index, PollOption pollOption) async {
    GeneralResponseModel? response = await Get.find<CommonApiController>().voteOnPoll(
        Get.find<UserController>().userModel.value.id!,
        issueDetailsList.last.issueTimeline![index].pollModel!.id!,
        int.parse(pollOption.id.toString()));
    int id = Get.find<HomeController>()
        .findVotedAnswerId(issueDetailsList.last.issueTimeline![index].pollModel!.poleAnswers!);

    if (id == 0) {
      if (response?.status?.success == true) {
        PoleAnswers poleAnswer = issueDetailsList.last.issueTimeline![index].pollModel!.poleAnswers!
            .where((element) => element.id.toString() == pollOption.id)
            .toList()
            .first;
        poleAnswer.votesCount = poleAnswer.votesCount! + 1;
        poleAnswer.isVoted = 1;
        issueDetailsList.last.issueTimeline![index].votesCount =
            issueDetailsList.last.issueTimeline![index].votesCount! + 1;
      }
    } else {
      PoleAnswers votedAnswer = issueDetailsList.last.issueTimeline![index].pollModel!.poleAnswers!
          .where((element) => element.id == id)
          .toList()
          .first;
      votedAnswer.votesCount = votedAnswer.votesCount! - 1;
      votedAnswer.isVoted = 0;
      PoleAnswers poleAnswer = issueDetailsList.last.issueTimeline![index].pollModel!.poleAnswers!
          .where((element) => element.id.toString() == pollOption.id)
          .toList()
          .first;
      poleAnswer.votesCount = poleAnswer.votesCount! + 1;
      poleAnswer.isVoted = 1;
    }
    update();
  }

  ///get issue timeline listing
  ///
  getIssueTimeline(int userId, {bool? updatePage = false, int? sortingIndex}) async {
    GeneralResponseModel? generalResponseModel = await Get.find<CommonApiController>()
        .getTimelineRequestForAllTypeOfPages(userId,
            pageNumber: updatePage!
                ? issueDetailsList.last.issueTimelinePagination.currentPage! + 1
                : issueDetailsList.last.issueTimelinePagination.currentPage!,
            issueId: userId,
            sortingIndex: sortingIndex);
    if (generalResponseModel?.status?.success == true) {
      if (updatePage) {
        issueDetailsList.last.issueTimeline ??= [];
        issueDetailsList.last.issueTimeline!.addAll(List<GlobalTimelineModel>.from(
                generalResponseModel?.data.map((element) => GlobalTimelineModel.fromJson(element)))
            .toList());
      } else {
        issueDetailsList.last.issueTimeline = List<GlobalTimelineModel>.from(
                generalResponseModel?.data.map((element) => GlobalTimelineModel.fromJson(element)))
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
      GeneralResponseModel? generalResponseModel = await IssuesRepository().getIssuesListing();
      if (generalResponseModel?.status?.success == true) {
        issuesListing = List<GlobalIssueModel>.from(
            generalResponseModel?.data.map((e) => GlobalIssueModel.fromJson(e))).toList();
        issuesDropDownListing = issuesListing!;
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

  ///get general issue details
  ///
  Future<GlobalIssueModel?> getGeneralIssueDetailRequest(int issueId) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await IssuesRepository().getIssueDetailsRepo(issueId);
      if (generalResponseModel?.status?.success == true) {
        return GlobalIssueModel.fromJson(generalResponseModel?.data);
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in getting issue detail => ${e.toString()}");
    }
    issuesListing ??= [];
    return null;
  }
}
