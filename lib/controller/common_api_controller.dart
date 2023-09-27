import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/position_on_issue_local.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/utils/util.dart';

class CommonApiController extends GetxController implements GetxService {
  ///local variables
  Rx<PositionOnIssueLocal>? positionOnIssueLocal = PositionOnIssueLocal().obs;
  GlobalKey<FormState> issueFormKey = GlobalKey();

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
      {String? endorsementableType = "User"}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .endorseRepoFunction(
              endorsedableType, endorsedableId, endorsementableId, comment,
              endorsementableType: endorsementableType);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        Get.put(PoliticianController(isPrivateView: false.obs));
        if (Get.find<PoliticianController>().politicianDetail != null) {
          Get.find<PoliticianController>().getPoliticianDetailRequest(
              Get.find<PoliticianController>().politicianDetail!.id!);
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
      PositionOnIssueLocal positionOnIssueLocal) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .createPositionOnIssueRepo(positionOnIssueLocal);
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
      log("exception in create position on issue request => ${e.toString()}");
      Util.dismiss();
    }
    return null;
  }

  ///updateIssue
  ///
  Future<GeneralResponseModel?> updateCustomIssueRequest(
      PositionOnIssueLocal positionOnIssueLocal) async {
    try {
      Util.showLoading(AppTexts.pleaseWait);
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .updatePositionOnIssueRepo(positionOnIssueLocal);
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
      log("exception in update position on issue request => ${e.toString()}");
      Util.dismiss();
    }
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
}
