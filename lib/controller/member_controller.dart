import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/meeting_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_member_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/local/local_member_model.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/utils/util.dart';

class MemberController extends GetxController {
  MemberController({required this.isPrivate});
  RxBool isMemberActive = false.obs;
  RxBool isPrivate = true.obs;
  Rx<LocalMemberModel> localCreateMember = LocalMemberModel().obs;
  List<GlobalMemberModel>? globalMemberList;
  List<GlobalMemberModel>? volunteersList;
  GlobalMemberModel? myMember;
  GlobalPaginationModel memberPagination = GlobalPaginationModel();
  ScrollController? memberScrollController = ScrollController();

  @override
  void onInit() {
    if (isPrivate.isTrue) {
      getMemberListApi(
          pageId: Get.find<PartyController>().myPartyDetails?.page?.id?.toString() ?? "");
      addListenerToMemberScrolling(
          Get.find<PartyController>().myPartyDetails?.page?.id?.toString() ?? "");
    }

    super.onInit();
  }

  updateIsMemberActive(bool val) {
    isMemberActive.value = val;
    update();
  }

  addListenerToMemberScrolling(String pageId) {
    memberScrollController!.addListener(() {
      if (memberScrollController!.position.maxScrollExtent ==
          memberScrollController!.position.pixels) {
        if (memberPagination.currentPage! < memberPagination.lastPage!) {
          getMemberListApi(updatePage: true, pageId: pageId);
        }
      }
    });
  }

  /// assign add new Member data based on enum to local model
  addUpMemberDetailToLocalModel(dynamic value, AddNewMemberEnum addMemberEnum) {
    switch (addMemberEnum) {
      case AddNewMemberEnum.email:
        localCreateMember.value.email = value;
        update();
        break;
      case AddNewMemberEnum.address:
        localCreateMember.value.address = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $addMemberEnum----->");
        }
    }
  }

  updateMyMember(GlobalMemberModel model) {
    myMember = model;
    update();
  }

/*


  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------Member REPO/API FUNCTIONS---------------------------\\
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

  */

  ///create New Products
  ///
  Future<GeneralResponseModel?> addNewMemberApi(String pageId) async {
    Util.showLoading(AppTexts.pleaseWait);

    GeneralResponseModel? generalResponseModel =
        await CommonRepository().addNewMemberRepo(localCreateMember.value, pageId);
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      GlobalMemberModel? model = GlobalMemberModel.fromJson(generalResponseModel.data);

      if (globalMemberList == null) {
        globalMemberList = [];
        globalMemberList?.insert(0, model);
      } else {
        globalMemberList?.insert(0, model);
      }

      localCreateMember.value = LocalMemberModel();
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

  getMemberListApi({
    bool updatePage = false,
    String? pageId,
  }) async {
    try {
      if (updatePage == true) {
        memberPagination.currentPage = memberPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().getMemberListRepo(pageId ?? "");
      if (generalResponseModel?.status?.success == true) {
        if (memberPagination.currentPage == 1) {
          globalMemberList = List<GlobalMemberModel>.from(
              generalResponseModel?.data.map((e) => GlobalMemberModel.fromJson(e))).toList();
          update();
        } else {
          globalMemberList ??= [];
          globalMemberList?.addAll(List<GlobalMemberModel>.from(
              generalResponseModel?.data.map((e) => GlobalMemberModel.fromJson(e))).toList());
          update();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          memberPagination = generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get member => ${e.toString()}");
    }
    update();
  }

  getMemberVolunteerListApi({
    bool updatePage = false,
    String? pageId,
  }) async {
    try {
      if (updatePage == true && memberPagination.currentPage! < memberPagination.lastPage!) {
        memberPagination.currentPage = memberPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().getMemberVolunteer(pageId!);
      if (generalResponseModel?.status?.success == true) {
        globalMemberList ??= [];
        globalMemberList = List<GlobalMemberModel>.from(
                generalResponseModel?.data['members'].map((e) => GlobalMemberModel.fromJson(e)))
            .toList();
        volunteersList = List<GlobalMemberModel>.from(
                generalResponseModel?.data['volunteers'].map((e) => GlobalMemberModel.fromJson(e)))
            .toList();
        update();
        if (generalResponseModel?.globalPaginationModel != null) {
          memberPagination = generalResponseModel!.globalPaginationModel!;
        }
        if (Get.isRegistered<MeetingController>() &&
            Get.find<MeetingController>().localCreateMeetingModel.value.id != null) {
          Get.find<MeetingController>().meetingMembersDataAssignment(
              Get.find<MeetingController>().meetingDetails?.meetingMembers ?? []);
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get member => ${e.toString()}");
    }
    globalMemberList ??= [];
    volunteersList ??= [];
    log("global members length => ${globalMemberList?.length}");
    update();
    Get.find<MeetingController>().update();
  }

  ///delete member
  deleteMemberRequest(String pageId, String userId) async {
    try {
      Util.showLoading(AppTexts.loading);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().removeMemberRepo(userId, pageId);
      if (generalResponseModel?.status?.success == true) {
        globalMemberList?.removeWhere((element) => element.id.toString() == userId);
        Util.showToast("Member removed successfully");
        Util.dismiss();
        Get.back();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel?.status?.message ?? "Here is an error");
        Util.dismiss();
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();

      log("exception in remove member  => ${e.toString()}");
    }
    update();
  }

  memberStatusUpdateRequest(String pageId, String userId, String status) async {
    try {
      Util.showLoading(AppTexts.loading);
      GeneralResponseModel? generalResponseModel =
          await CommonRepository().updateMemberStatusRepo(userId, pageId, status);
      if (generalResponseModel?.status?.success == true) {
        if (status == "accepted") {
          Get.find<PartyController>().partyDetail?.page?.memberStatus = "accepted";
          Get.find<PartyController>().update();
          Util.showErrorSnackBar(AppTexts.youHaveAcceptedTheInvitation);
          if (Get.previousRoute != routeViewPartyScreen) {
            log("hereee 1");
            if (Get.find<PartyController>().isParty.isTrue) {
              Get.find<PartyController>().isPublic.value = true;
              Get.toNamed(routeViewPartyScreen, arguments: false);
              Get.find<PartyController>().updateIsParty(true);
            } else {
              Get.find<PartyController>().isPublic.value = true;
              Get.toNamed(routeViewPartyScreen, arguments: false);
              Get.find<PartyController>().updateIsParty(false);
              Get.find<PartyController>().update();
            }
          } else {
            log("hereee 2");
            Navigator.of(Get.context!).pop();
          }
        } else {
          Get.find<PartyController>().partyDetail?.page?.memberStatus = "rejected";
          Get.find<PartyController>().update();
          Get.back();
          Util.showErrorSnackBar(AppTexts.youHaveDeclinedTheInvitation);
        }

        Util.dismiss();
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel?.status?.message ?? "Here is an error");
        Util.dismiss();
      } else {
        Util.dismiss();
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();

      log("exception in remove member  => ${e.toString()}");
    }
    update();
  }
}
