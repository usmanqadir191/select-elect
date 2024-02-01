import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/controller/home_controller.dart';
import 'package:select_elect/controller/issues_controller.dart';
import 'package:select_elect/controller/local_data_controllers/post_synchronization_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/local_data_maintain_functions/add_update_remove_profile_banner_images_locally/add_update_remove_event_banner_image.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/states_models/global_volunteer_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/comment_model.dart';
import 'package:select_elect/model/local/issue_description.dart';
import 'package:select_elect/model/local/local_report_model.dart';
import 'package:select_elect/model/local/position_on_issue_local.dart';
import 'package:select_elect/model/local/volunteer_model.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/repositories/user_repository.dart';
import 'package:select_elect/utils/util.dart';

class CommonApiController extends GetxController implements GetxService {
  ///local variables
  Rx<PositionOnIssueLocal>? positionOnIssueLocal = PositionOnIssueLocal().obs;
  TextEditingController issueTitle = TextEditingController();
  RxString generalIssueDescription = "".obs;
  RxBool isParty = false.obs;
  GlobalKey<FormState> issueFormKey = GlobalKey();
  RxBool isClose = false.obs;
  List<PositionOnIssueLocal> positionOnIssues = [];
  List<PositionOnIssueLocal> relatedIssues = [];
  LocalReportModel? localReportModel;
  late PageTypeEnums pageType;
  GlobalVolunteerModel? globalVolunteer;
  int? pageId;
  int? oldIndex = 0;
  int newIndex = 0;
  int receivedMedia = 0;
  int totalMedia = 0;

  ///
  /// close reorder issue popup
  ///

  closeHomePopUp(bool value) {
    isClose.value = value;
    update();
  }

  ///function to update the page type
  ///
  updateCurrentPageType(bool value) {
    isParty.value = value;
    update();
  }

  setReOrderIndexes(int oldIndex, int newIndex, {bool? isGeneral = true}) {
    if (oldIndex < newIndex) {
      newIndex = newIndex - 1;
    }
    if (isGeneral!) {
      final PositionOnIssueLocal item = positionOnIssues.removeAt(oldIndex);
      positionOnIssues.insert(newIndex, item);
    }
    List<PositionOnIssueLocal> issues = [];
    positionOnIssues.first.isOpened = true;
    issues.addAll(positionOnIssues);
    if (Get.isRegistered<PoliticianController>()) {
      Get.find<PoliticianController>()
          .politicianDetailList
          .last
          .politicianDetailModel
          .page
          ?.issues = issues;
      Get.find<PoliticianController>().update();
    } else if (Get.isRegistered<PartyController>()) {
      Get.find<PartyController>().partyDetail?.page?.issues = issues;
      Get.find<PartyController>().update();
    }
    reorderTheIssues(issues);
    update();
  }

  ///updateIssuesToMainProfileDetails
  ///
  updateMainProfileDetailIssues(List<PositionOnIssueLocal> issues) {
    ///updating politician issues
    if (Get.isRegistered<PoliticianController>()) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      politicianController.politicianDetailList.every((element) {
        if (element.pageId == pageId) {
          element.politicianDetailModel.page?.issues = issues;
          politicianController.update();
        }
        return true;
      });
    }

    ///updating party issues
    if (Get.isRegistered<PartyController>()) {
      PartyController partyController = Get.find<PartyController>();
      if (partyController.partyDetail?.page?.id == pageId) {
        partyController.partyDetail?.page?.issues = issues;
        partyController.update();
      }
    }
  }

  ///updateIssuesListing function
  ///
  updateIssuesFunction(List<PositionOnIssueLocal> issues, PageTypeEnums type, int id) {
    positionOnIssues = [];
    positionOnIssues = issues;
    pageType = type;
    pageId = id;
    update();
    getRelatedIssues(id);
  }

  ///remove pages profile or banner image or both
  ///
  Future<GeneralResponseModel?> removePagesProfileOrBannerImagesRequest(
      int userId, int profile, int banner, PageTypeEnums type) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .removePageProfileOrBannerImagesRepo(userId, profile, banner, type);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        removeProfileOrBannerImageFromSelectedPageType(userId, profile, banner, type);
        Util.dismiss();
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
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  ///function to remove removed images from local
  removeProfileOrBannerImageFromSelectedPageType(
      int userId, int profile, int banner, PageTypeEnums pageType) {
    if (pageType.name == PageTypeEnums.Politician.name) {
      if (profile == 1) {
        Get.find<PoliticianController>()
            .politicianDetailList
            .last
            .politicianDetailModel
            .page
            ?.profileImage = null;

        Get.find<PoliticianController>().removeProfileImage(userId);
      }
      if (banner == 1) {
        Get.find<PoliticianController>()
            .politicianDetailList
            .last
            .politicianDetailModel
            .page
            ?.bannerImage = null;

        Get.find<PoliticianController>().removeBannerImage(userId);
      }
    } else if (pageType.name == PageTypeEnums.Political_Party.name) {
      Get.find<PartyController>()
          .removeProfileOrBannerImagesForPartyOrOrganization(userId, profile, banner, "Party");
    } else if (pageType.name == PageTypeEnums.Organization.name) {
      Get.find<PartyController>().removeProfileOrBannerImagesForPartyOrOrganization(
          userId, profile, banner, "Organization");
    } else if (pageType.name == PageTypeEnums.Business.name) {
      Get.find<VendorController>().removeProfileOrBannerImages(userId, profile, banner);
    } else if (pageType.name == PageTypeEnums.Event.name) {
      if (Get.isRegistered<EventController>()) {
        AddUpdateRemoveEventBannerImageFunctions()
            .removeImageReflectionOnEventsListingAndDetails(userId);
      }
    }
  }

  ///api request to follow a page, user or anything else
  ///
  Future<GeneralResponseModel?> followRequest(int followableId, int followerableId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().followRepo(followableId, followerableId);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  ///api request to like a page, user or anything else
  ///
  Future<GeneralResponseModel?> likeRequest(
      String likeableType, int likeableId, int likerableId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().likeRepoFunction(likeableType, likeableId, likerableId);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  ///api request to unfollow a page, user or anything else
  ///
  Future<GeneralResponseModel?> unfollowRequest(int followableId, int followerableId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().unfollowRepo(followableId, followerableId);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  ///api request to unlike a page, user or anything else
  ///
  Future<GeneralResponseModel?> unlikeRequest(
      String followableType, int followableId, int followerableId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().unlikeRepoFunction(followableType, followableId, followerableId);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  ///api request to endorse a page, user or anything else
  ///
  Future<GeneralResponseModel?> endorseRequest(
      String endorsedableType, int endorsedId, int endorsementId, String comment,
      {PageTypeEnums? pageTypeEnums = PageTypeEnums.Politician}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().endorseRepoFunction(endorsedId, endorsementId, comment);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        Get.put(PoliticianController(isPrivateView: false.obs));

        if (pageTypeEnums == PageTypeEnums.Politician) {
          Get.find<PoliticianController>().getPoliticianDetailRequest(
              Get.find<PoliticianController>().politicianDetailList.last.politicianDetailModel.id!,
              getOtherDetails: false);
        } else if (Get.isRegistered<PartyController>() &&
            Get.find<PartyController>().partyDetail != null &&
            pageTypeEnums == PageTypeEnums.Political_Party) {
          Get.find<PartyController>().getPartyDetailRequest(
              Get.find<PartyController>().partyDetail!.id!,
              isPrivate: false,
              getOtherDetails: false);
        } else if (Get.isRegistered<PartyController>() &&
            Get.find<PartyController>().partyDetail != null &&
            pageTypeEnums == PageTypeEnums.Organization) {
          Get.find<PartyController>().getOrganizationDetailRequest(
              Get.find<PartyController>().partyDetail!.id!,
              isPrivate: false,
              getOtherDetails: false);
        }
        Util.dismiss();
        Get.back();
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
      return null;
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  ///createCustomIssue
  ///
  Future<GeneralResponseModel?> createCustomIssueRequest(
      PositionOnIssueLocal positionOnIssue) async {
    if (positionOnIssue.generalIssueId != null) {
      positionOnIssue.id = positionOnIssue.generalIssueId;
    }
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().createPositionOnIssueRepo(positionOnIssue);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        Util.showToast(generalResponseModel.status!.message!);

        positionOnIssues.add(PositionOnIssueLocal.fromJson(generalResponseModel.data));
        positionOnIssues.first.isOpened = true;
        updateMainProfileDetailIssues(positionOnIssues);
        positionOnIssueLocal = PositionOnIssueLocal(description: IssueDescription()).obs;
        positionOnIssueLocal?.value.description?.description = null;
        issueTitle.clear();
        update();
        Get.back();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in create position on issue request => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///updateIssue
  ///
  Future<GeneralResponseModel?> updateCustomIssueRequest(PositionOnIssueLocal positionOnIssue,
      {bool? isCustom = false}) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().updatePositionOnIssueRepo(positionOnIssue);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        PositionOnIssueLocal? positionOnIssue =
            PositionOnIssueLocal.fromJson(generalResponseModel?.data);
        Util.showToast(generalResponseModel!.status!.message!);
        int? index = positionOnIssues.indexWhere((element) => element.id == positionOnIssue.id);
        issueTitle.clear();
        if (index != -1) {
          positionOnIssues.removeAt(index);
          positionOnIssues.insert(index, positionOnIssue);
          positionOnIssues.first.isOpened = true;
        }
        positionOnIssueLocal = PositionOnIssueLocal(description: IssueDescription()).obs;
        positionOnIssueLocal?.value.description?.description = null;
        updateMainProfileDetailIssues(positionOnIssues);
        positionOnIssueLocal = PositionOnIssueLocal(description: IssueDescription()).obs;
        Util.dismiss();
        update();
        Get.back();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in update position on issue request => ${e.toString()}");
      Util.dismiss();
    }
    update();

    return null;
  }

  ///deleteIssue
  ///
  Future<GeneralResponseModel?> deleteCustomIssue(int id) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().deletePositionOnIssueRepo(id);

      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        positionOnIssues.removeWhere((element) => element.id == id);
        positionOnIssues.removeWhere((element) => element.id == id);
        if (positionOnIssues.isNotEmpty) {
          positionOnIssues.first.isOpened = true;
        }
        updateMainProfileDetailIssues(positionOnIssues);
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in delete position on issue request => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///get page related issues
  ///
  Future<GeneralResponseModel?> getRelatedIssues(int id) async {
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository().getRelatedIssues(id);
      if (generalResponseModel?.status?.success == true) {
        relatedIssues = List<PositionOnIssueLocal>.from(
            generalResponseModel?.data.map((e) => PositionOnIssueLocal.fromJson(e))).toList();
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get related issues => ${e.toString()}");
    }
    return null;
  }

  ///deleteIssue
  ///
  Future<GeneralResponseModel?> reorderTheIssues(List<PositionOnIssueLocal> issues) async {
    List<Map> issuesOrder = [];
    for (int i = 0; i < issues.length; i++) {
      issuesOrder.add({
        "page_id": issues[i].pageId ?? pageId,
        "position_issue_id": issues[i].id,
        "order_id": i + 1,
      });
    }
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().reOrderPositionOnIssuesRepo(issuesOrder);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        update();
        positionOnIssues.every((element) {
          element.isOpened = false;
          return true;
        });
        positionOnIssues.first.isOpened = true;
        updateMainProfileDetailIssues(positionOnIssues);
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in reordering position on issue request => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///become volunteer function(function to submit a volunteer request)
  ///

  Future<GeneralResponseModel?> becomeVolunteerRequest(LocalVolunteerModel volunteerLocal) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().becomeVolunteerRepo(volunteerLocal);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in become a volunteer request => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///accept or reject volunteer function -
  Future<GeneralResponseModel?> acceptOrRejectVolunteerRequest(
      String pageId, String status, String userId) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().acceptOrDeclineVolunteer(pageId, status, userId);
      if (generalResponseModel?.status?.success == true) {
        Get.find<StatesController>().selectedVolunteer?.globalVolunteerModel?.status =
            generalResponseModel?.data['status'];
        Get.find<StatesController>().update();
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        update();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in accept/reject a volunteer request => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///get single volunteer
  getSingleVolunteerRequest(String pageId, String userId) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().getSingleVolunteerRepo(pageId, userId);
      if (generalResponseModel?.status?.success == true) {
        Get.put(StatesController());
        Get.find<StatesController>().selectedVolunteer = GlobalVolunteers();
        Get.find<StatesController>().selectedVolunteer?.userGlobal =
            UserGlobal.fromJson(generalResponseModel?.data['user'] ?? {});
        Get.find<StatesController>().selectedVolunteer?.globalVolunteerModel =
            GlobalVolunteerModel.fromJson(generalResponseModel?.data ?? {});
        Get.find<StatesController>().update();

        Get.toNamed(routeVolunteerInfo, arguments: [
          false,
          Get.find<StatesController>().selectedVolunteer?.globalVolunteerModel?.status
        ]);
        Util.dismiss();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Get.find<StatesController>().selectedVolunteer?.globalVolunteerModel =
            GlobalVolunteerModel();
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        update();
      } else {
        Get.find<StatesController>().selectedVolunteer?.globalVolunteerModel =
            GlobalVolunteerModel();
        update();
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Get.find<StatesController>().selectedVolunteer?.globalVolunteerModel = GlobalVolunteerModel();
      log("exception in accept/reject a volunteer request => ${e.toString()}");
      Util.dismiss();
    }
    update();
  }

  ///common function to get timeline listing of any page
  ///
  Future<GeneralResponseModel?> getTimelineRequestForAllTypeOfPages(int id,
      {bool? updatePage = false,
      pageNumber = 1,
      bool? isGeneral = false,
      int? isPublic = 0,
      int? issueId,
      int? sortingIndex}) async {
    try {
      GeneralResponseModel? generalResponseModel = await UserRepository().getMyTimeLineListing(id,
          page: pageNumber,
          isGeneral: isGeneral,
          isPublic: isPublic,
          issueId: issueId,
          sortingIndex: sortingIndex,
          perPage: 10);
      if (generalResponseModel?.status?.success == true) {
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
        return generalResponseModel;
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in getting timeline request => ${e.toString()}");
    }
    Util.dismiss();
    update();
    return null;
  }

  ///function to delete a post
  ///
  Future<GeneralResponseModel?> deletePostRequest(int id,
      {TimelineTypeEnums? timelineTypeEnum}) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().deletePostRepoRequest(id);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        deletedPostEffectOnBusinessTimeline(id);
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in delete a post request => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///deleted post effect on business timeline
  ///
  deletedPostEffectOnBusinessTimeline(int postId) {
    removeDeletedPostFromNewsFeed(postId);
    removeDeletedPostFromUserTimeline(postId);
    removeDeletedPostFromEventTimeline(postId);
    removeDeletedPostFromPoliticianTimeline(postId);
    removeDeletedPostFromPartyTimeline(postId);
    removeDeletedPostFromBusinessTimeline(postId);
    removeDeletedPostFromIssueTimeline(postId);
  }

  ///function to remove post from home newsfeed on deletion
  ///
  removeDeletedPostFromNewsFeed(int id) {
    if (Get.isRegistered<HomeController>()) {
      HomeController homeController = Get.find<HomeController>();
      homeController.newsFeedListing?.removeWhere((element) => element.id == id);
      homeController.update();
    }
  }

  ///function to remove post from user's timeline on deletion
  ///
  removeDeletedPostFromUserTimeline(int id) {
    if (Get.isRegistered<ProfileViewController>()) {
      ProfileViewController profileViewController = Get.find<ProfileViewController>();
      profileViewController.userProfileDetailsList.last.timelineListing
          ?.removeWhere((element) => element.id == id);
      profileViewController.userProfileDetailsList.last.timelineListing
          ?.removeWhere((element) => element.id == id);
      profileViewController.update();
    }
  }

  ///function to remove post from event's timeline on deletion
  ///
  removeDeletedPostFromEventTimeline(int id) {
    if (Get.isRegistered<EventController>() &&
        Get.find<EventController>().eventsDetails.isNotEmpty) {
      EventController eventController = Get.find<EventController>();
      eventController.eventsDetails.last.eventTimeline?.removeWhere((element) => element.id == id);
      eventController.eventsDetails.last.eventTimeline?.removeWhere((element) => element.id == id);
      eventController.update();
    }
  }

  ///function to remove post from politician's timeline on deletion
  ///
  removeDeletedPostFromPoliticianTimeline(int id) {
    if (Get.isRegistered<PoliticianController>() &&
        Get.find<PoliticianController>().politicianDetailList.isNotEmpty) {
      PoliticianController politicianController = Get.find<PoliticianController>();
      politicianController.politicianDetailList.every((politiciansProfile) {
        politiciansProfile.timelineListing?.removeWhere((post) => post.id == id);
        return true;
      });
      politicianController.update();
    }
  }

  ///function to remove post from party's timeline on deletion
  ///
  removeDeletedPostFromPartyTimeline(int id) {
    if (Get.isRegistered<PartyController>() &&
        Get.find<PartyController>().timelineListing != null) {
      PartyController partyController = Get.find<PartyController>();
      partyController.timelineListing?.removeWhere((post) => post.id == id);
      partyController.update();
    }
  }

  ///function to remove post from business's timeline on deletion
  ///
  removeDeletedPostFromBusinessTimeline(int id) {
    if (Get.isRegistered<VendorController>() &&
        Get.find<VendorController>().timelinePosts != null) {
      VendorController vendorController = Get.find<VendorController>();
      vendorController.timelinePosts?.removeWhere((post) => post.id == id);
      vendorController.update();
    }
  }

  ///function to remove post from issue's timeline on deletion
  ///
  removeDeletedPostFromIssueTimeline(int id) {
    if (Get.isRegistered<IssuesController>() &&
        Get.find<IssuesController>().issueDetailsList.isNotEmpty) {
      IssuesController issuesController = Get.find<IssuesController>();
      issuesController.issueDetailsList.every((issueDetails) {
        issueDetails.issueTimeline?.removeWhere((post) => post.id == id);
        return true;
      });
      issuesController.update();
    }
  }

  ///add comment to a post
  ///
  Future<GeneralResponseModel?> addCommentRequest(CommentModel commentModel) async {
    try {
      final fields = <String, String>{
        "post_id": commentModel.postId.toString(),
        "user_id": commentModel.userId.toString(),
        "comment_text": commentModel.text ?? "",
      };
      if (commentModel.parentId != null) {
        fields.addAll({"parent_id": "${commentModel.parentId}"});
      }
      http.MultipartRequest request =
          http.MultipartRequest("POST", ApiHelper().getApiUrls()[ApiHelper().addComment]!);
      if (commentModel.commentImage != null) {
        String temp = p.extension(commentModel.commentImage!.path).replaceAll(".", "");
        http.MultipartFile multipartFile = await http.MultipartFile.fromPath(
          'comment_image',
          commentModel.commentImage!.path,
          contentType: MediaType(
            'image',
            temp,
          ),
        );
        request.files.add(multipartFile);
      }
      request.fields.addAll(fields);
      request.headers.addAll(ApiHelper().getAuthHeader());
      dynamic response = await CommonRepository().multiPartRequestRepoFunction(request);
      return GeneralResponseModel.fromJson(response);
    } catch (e) {
      log("exception in add comment request => ${e.toString()}");
      return null;
    }
  }

  ///function to update the comment
  ///
  Future<GeneralResponseModel?> updateCommentRequest(CommentModel commentModel) async {
    try {
      final fields = <String, String>{
        "post_id": commentModel.postId.toString(),
        "user_id": commentModel.userId.toString(),
        "comment_text": commentModel.text ?? "",
        "_method": "put"
      };
      if (commentModel.parentId != null && commentModel.parentId != 0) {
        fields.addAll({"parent_id": "${commentModel.parentId}"});
      }
      http.MultipartRequest request = http.MultipartRequest("POST",
          Uri.parse("${ApiHelper().getApiUrls()[ApiHelper().updateComment]!}${commentModel.id}"));
      if (commentModel.commentImage != null) {
        String temp = p.extension(commentModel.commentImage!.path).replaceAll(".", "");
        http.MultipartFile multipartFile = await http.MultipartFile.fromPath(
          'comment_image',
          commentModel.commentImage!.path,
          contentType: MediaType(
            'image',
            temp,
          ),
        );
        request.files.add(multipartFile);
      }
      request.fields.addAll(fields);
      request.headers.addAll(ApiHelper().getAuthHeader());

      dynamic response = await CommonRepository().multiPartRequestRepoFunction(request);

      return GeneralResponseModel.fromJson(response);
    } catch (e) {
      log("exception in add comment request => ${e.toString()}");
      return null;
    }
  }

  ///function to delete the comment
  ///
  Future<GeneralResponseModel?> deleteCommentRequest(int id) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().deleteCommentRepoRequest(id);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in delete a comment request => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///function to get comments listing on a post
  ///
  Future<GeneralResponseModel?> getCommentsListingRequest(int id, int? page) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().getCommentListingRepo(id, page);
      if (generalResponseModel?.status?.success == true) {
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in getting comments listing => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///delete media request function
  ///
  Future<GeneralResponseModel?> deleteMediaRequestFunction(List<int> mediaId) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().deleteMediaRepoFunction(mediaId);
      if (generalResponseModel?.status?.success == true) {
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in delete media request => ${e.toString()}");
    }
    return null;
  }

  ///turn on/off comments request function
  ///
  Future<GeneralResponseModel?> turnOnOffCommentsRequestFunction(
      int postId, TimelineTypeEnums timelineTypeEnum, int commentStatus) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().turnOnOffCommentsRepoFunction(postId, commentStatus);
      if (generalResponseModel?.status?.success == true) {
        Get.find<PostSynchronizationController>()
            .postCommentsOnOffChangeEffect(postId, timelineTypeEnum, commentStatus);
        if (commentStatus == 0) {
          Util.showToast(AppTexts.commentsTurnedOff);
        } else {
          Util.showToast(AppTexts.commentTurnOn);
        }
        Util.dismiss();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("Exception in on/off comments request => ${e.toString()}");
      Util.dismiss();
    }
    Util.dismiss();
    return null;
  }

  ///api function to vote on poll
  ///
  Future<GeneralResponseModel?> voteOnPoll(int userId, int pollQuestionId, int pollAnswerId) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().repoFunctionToVoteOnPoll(userId, pollQuestionId, pollAnswerId);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("Exception in on/off comments request => ${e.toString()}");
      Util.dismiss();
    }
    Util.dismiss();
    return null;
  }

  ///api function to report the content or any profile
  ///
  Future<GeneralResponseModel?> reportRequest(LocalReportModel reportModel) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().reportTheContentRepo(reportModel);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        return generalResponseModel;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("Exception in on/off comments request => ${e.toString()}");
      Util.dismiss();
    }
    Util.dismiss();
    return null;
  }
}
