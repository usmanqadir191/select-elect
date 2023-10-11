import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/IssueDescription.dart';
import 'package:select_elect/model/local/position_on_issue_local.dart';
import 'package:select_elect/model/local/volunteer_model.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/utils/util.dart';

class CommonApiController extends GetxController implements GetxService {
  ///local variables
  Rx<PositionOnIssueLocal>? positionOnIssueLocal = PositionOnIssueLocal().obs;
  RxString generalIssueDescription = "".obs;
  GlobalKey<FormState> issueFormKey = GlobalKey();
  RxBool isClose = false.obs;
  List<PositionOnIssueLocal> positionOnIssues = [];
  List<PositionOnIssueLocal> relatedIssues = [];
  List<PositionOnIssueLocal> generalIssues = [];
  List<PositionOnIssueLocal> customIssues = [];
  late PageTypeEnums pageType;
  int? pageId;
  int? oldIndex = 0;
  int newIndex = 0;

  ///
  /// close reorder issue popup
  ///

  closeHomePopUp(bool value) {
    isClose.value = value;
    update();
  }

  setReOrderIndexes(int oldIndex, int newIndex, {bool? isGeneral = true}) {
    if (oldIndex < newIndex) {
      newIndex = newIndex - 1;
    }
    log("old index: $oldIndex");
    log("new index: $newIndex");
    if (isGeneral!) {
      final PositionOnIssueLocal item = generalIssues.removeAt(oldIndex);
      log("general issues length before adding${generalIssues.length}");
      generalIssues.insert(newIndex, item);
      log("general issues length before adding${generalIssues.length}");
    } else {
      final PositionOnIssueLocal item = customIssues.removeAt(oldIndex);
      log("custom issues length before adding${generalIssues.length}");
      customIssues.insert(newIndex, item);
      log("custom issues length before adding${generalIssues.length}");
    }
    List<PositionOnIssueLocal> issues = [];

    issues.addAll(generalIssues);
    issues.addAll(customIssues);
    if (Get.isRegistered<PoliticianController>()) {
      Get.find<PoliticianController>()
          .politicianDetail
          ?.page
          ?.positionOnIssues = issues;
      Get.find<PoliticianController>().update();
    } else if (Get.isRegistered<PartyController>()) {
      Get.find<PartyController>().partyDetail?.page?.positionOnIssues = issues;
      Get.find<PartyController>().update();
    }
    reorderTheIssues(issues);
    update();
  }

  ///updateIssuesListing function
  ///
  updateIssuesFunction(
      List<PositionOnIssueLocal> issues, PageTypeEnums type, int id) {
    positionOnIssues = [];
    generalIssues = [];
    customIssues = [];
    positionOnIssues = issues;
    pageType = type;
    pageId = id;
    for (PositionOnIssueLocal issue in issues) {
      if (issue.isGeneral == 1) {
        generalIssues.add(issue);
      } else {
        customIssues.add(issue);
      }
    }
    update();
    getRelatedIssues(id);
  }

  ///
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
        removeProfileOrBannerImageFromSelectedPageType(
            userId, profile, banner, type);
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
        if (Get.find<PoliticianController>().politicianDetail != null) {
          Get.find<PoliticianController>()
              .politicianDetail
              ?.page
              ?.profileImage = null;
        }
        Get.find<PoliticianController>().removeProfileImage(userId);
      }
      if (banner == 1) {
        if (Get.find<PoliticianController>().politicianDetail != null) {
          Get.find<PoliticianController>().politicianDetail?.page?.bannerImage =
              null;
        }
        Get.find<PoliticianController>().removeBannerImage(userId);
      }
    } else if (pageType.name == PageTypeEnums.Political_Party.name) {
      Get.find<PartyController>()
          .removeProfileOrBannerImagesForPartyOrOrganization(
              userId, profile, banner, "Party");
    } else if (pageType.name == PageTypeEnums.Organization.name) {
      Get.find<PartyController>()
          .removeProfileOrBannerImagesForPartyOrOrganization(
              userId, profile, banner, "Organization");
    } else if (pageType.name == PageTypeEnums.Vendor.name) {
      Get.find<VendorController>()
          .removeProfileOrBannerImages(userId, profile, banner);
    }
  }

  ///api request to follow a page, user or anything else
  ///
  Future<GeneralResponseModel?> followRequest(
      String followableType, int followableId, int followerableId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .followRepo(followableType, followableId, followerableId);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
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
      String followableType, int followableId, int followerableId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .likeRepoFunction(followableType, followableId, followerableId);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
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
  Future<GeneralResponseModel?> unfollowRequest(
      String followableType, int followableId, int followerableId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .unfollowRepo(followableType, followableId, followerableId);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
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
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .unlikeRepoFunction(followableType, followableId, followerableId);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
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
  Future<GeneralResponseModel?> endorseRequest(String endorsedableType,
      int endorsedableId, int endorsementableId, String comment,
      {String? endorsementableType = "User",
      PageTypeEnums? pageTypeEnums = PageTypeEnums.Politician}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .endorseRepoFunction(
              endorsedableType, endorsedableId, endorsementableId, comment,
              endorsementableType: endorsementableType);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        Get.put(PoliticianController(isPrivateView: false.obs));

        if (Get.find<PoliticianController>().politicianDetail != null &&
            pageTypeEnums == PageTypeEnums.Politician) {
          Get.find<PoliticianController>().getPoliticianDetailRequest(
              Get.find<PoliticianController>().politicianDetail!.id!);
        } else if (Get.isRegistered<PartyController>() &&
            Get.find<PartyController>().partyDetail != null &&
            pageTypeEnums == PageTypeEnums.Political_Party) {
          Get.find<PartyController>().getPartyDetailRequest(
              Get.find<PartyController>().partyDetail!.id!,
              isPrivate: false);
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
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().createPositionOnIssueRepo(positionOnIssue);
      log('general response model => ${generalResponseModel?.toJson()}');
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        Util.showToast(generalResponseModel.status!.message!);
        customIssues
            .add(PositionOnIssueLocal.fromJson(generalResponseModel.data));
        customIssues.first.isOpened = true;
        positionOnIssueLocal =
            PositionOnIssueLocal(description: IssueDescription()).obs;
        if (pageType == PageTypeEnums.Politician) {
          Get.find<PoliticianController>()
              .politicianDetail
              ?.page
              ?.positionOnIssues ??= [];
          Get.find<PoliticianController>()
              .politicianDetail
              ?.page
              ?.positionOnIssues
              ?.add(PositionOnIssueLocal.fromJson(generalResponseModel.data));
          Get.find<PoliticianController>().update();
        } else if (pageType == PageTypeEnums.Political_Party) {}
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
  Future<GeneralResponseModel?> updateCustomIssueRequest(
      PositionOnIssueLocal positionOnIssue,
      {bool? isCustom = false}) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().updatePositionOnIssueRepo(positionOnIssue);
      log('general response model => ${generalResponseModel?.toJson()}');
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        PositionOnIssueLocal? positionOnIssue =
            PositionOnIssueLocal.fromJson(generalResponseModel?.data);
        Util.showToast(generalResponseModel!.status!.message!);
        if (isCustom!) {
          int? index = customIssues
              .indexWhere((element) => element.id == positionOnIssue.id);
          if (index != -1) {
            customIssues.removeAt(index);
            customIssues.insert(index, positionOnIssue);
            customIssues.first.isOpened = true;
          }
        } else {
          int? index = generalIssues
              .indexWhere((element) => element.id == positionOnIssue.id);
          if (index != -1) {
            generalIssues.removeAt(index);
            generalIssues.insert(index, positionOnIssue);
            generalIssues.first.isOpened = true;
          }
        }
        positionOnIssueLocal =
            PositionOnIssueLocal(description: IssueDescription()).obs;
        if (pageType == PageTypeEnums.Politician) {
          Get.find<PoliticianController>()
              .politicianDetail
              ?.page
              ?.positionOnIssues ??= [];
          int? index = Get.find<PoliticianController>()
              .politicianDetail
              ?.page
              ?.positionOnIssues
              ?.indexWhere((element) => element.id == positionOnIssue.id);
          if (index != null) {
            Get.find<PoliticianController>()
                .politicianDetail
                ?.page
                ?.positionOnIssues
                ?.removeAt(index);
            Get.find<PoliticianController>()
                .politicianDetail
                ?.page
                ?.positionOnIssues
                ?.insert(index,
                    PositionOnIssueLocal.fromJson(generalResponseModel.data));
          }
          Get.find<PoliticianController>().update();
        } else if (pageType == PageTypeEnums.Political_Party) {}
        positionOnIssueLocal =
            PositionOnIssueLocal(description: IssueDescription()).obs;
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
      log('general response model => ${generalResponseModel?.toJson()}');
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        Util.showToast(generalResponseModel!.status!.message!);
        customIssues.removeWhere((element) => element.id == id);
        positionOnIssues.removeWhere((element) => element.id == id);
        if (customIssues.isNotEmpty) {
          customIssues.first.isOpened = true;
        }
        if (positionOnIssues.isNotEmpty) {
          positionOnIssues.first.isOpened = true;
        }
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
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().getRelatedIssues(id);
      if (generalResponseModel?.status?.success == true) {
        relatedIssues = List<PositionOnIssueLocal>.from(generalResponseModel
            ?.data
            .map((e) => PositionOnIssueLocal.fromJson(e))).toList();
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
    relatedIssues ??= [];
    return null;
  }

  ///deleteIssue
  ///
  Future<GeneralResponseModel?> reorderTheIssues(
      List<PositionOnIssueLocal> issues) async {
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
      log('general response model => ${generalResponseModel?.toJson()}');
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
      log("exception in reordering position on issue request => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///become volunteer function(function to submit a volunteer request)
  ///

  Future<GeneralResponseModel?> becomeVolunteerRequest(
      LocalVolunteerModel volunteerLocal) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().becomeVolunteerRepo(volunteerLocal);
      log('general response model => ${generalResponseModel?.toJson()}');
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
}
