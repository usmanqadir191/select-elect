// ignore_for_file: use_build_context_synchronously

import 'dart:developer';
import 'dart:io';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/member_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_meeting_model.dart';
import 'package:select_elect/model/global/global_member_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/local/local_meeting_model.dart';
import 'package:select_elect/model/local/local_post_media.dart';
import 'package:select_elect/repositories/meeting_repository.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class MeetingController extends GetxController {
  MeetingController(this.isPrivate);

  Rx<LocalMeetingModel> localCreateMeetingModel = LocalMeetingModel().obs;
  List<GlobalMemberModel>? listOfInvitedMember = [];
  List<GlobalMeetingModel>? globalMeetingList;
  List<GlobalMeetingModel>? upComingMeetings;
  List<GlobalMeetingModel>? pastMeetings;
  GlobalMeetingModel? meetingDetails;
  String? meetingMinutes;
  GlobalPaginationModel meetingPagination = GlobalPaginationModel();
  GlobalPaginationModel invitedMeetingsPagination = GlobalPaginationModel();
  ScrollController meetingScrollController = ScrollController();
  ScrollController invitedMeetingsScrollController = ScrollController();
  TextEditingController meetingDate = TextEditingController();
  TextEditingController startTime = TextEditingController();
  TextEditingController endTime = TextEditingController();
  RxBool selectAll = false.obs;
  GlobalKey<FormState> createMeetingFormKey = GlobalKey();
  RxBool isPrivate = false.obs;
  TextEditingController searchKeyword = TextEditingController();
  RxBool meetingDetailSeeMore = false.obs;

  @override
  void onInit() {
    if (Get.isRegistered<PartyController>()) {
      getMeetingListApi(
          userId: Get.find<PartyController>().myPartyDetails?.page?.user?.id.toString() ?? "");
      addListenerToManageScrolling(
          userId: Get.find<PartyController>().myPartyDetails?.page?.user?.id.toString() ?? "");
    } else {
      getUserInvitedMeetingsListing();
    }
    addListenerToInvitedMeetingsScrollController();

    super.onInit();
  }

  /// assign add new meeting data based on enum to local model
  addUpMeetingDataToLocalModel(dynamic value, AddMeetingEnums addMeetingEnums) {
    switch (addMeetingEnums) {
      case AddMeetingEnums.agenda:
        localCreateMeetingModel.value.meetingAgenda = value;
        update();
        break;
      case AddMeetingEnums.date:
        localCreateMeetingModel.value.date = value;
        update();
        break;
      case AddMeetingEnums.startTime:
        localCreateMeetingModel.value.startTime = value;
        update();
        break;
      case AddMeetingEnums.endTime:
        localCreateMeetingModel.value.endTime = value;
        update();
        break;
      case AddMeetingEnums.type:
        localCreateMeetingModel.value.type = value;
        update();
        break;
      case AddMeetingEnums.venue:
        localCreateMeetingModel.value.venue = value;
        update();
        break;
      case AddMeetingEnums.meetingLink:
        localCreateMeetingModel.value.meetingLink = value;
        update();
        break;
      case AddMeetingEnums.description:
        localCreateMeetingModel.value.description = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $addMeetingEnums----->");
        }
    }
  }

  addedSelectedImagesToCreateMeetingModel(
    List<XFile> files,
  ) {
    localCreateMeetingModel.value.meetingMedia ??= [];
    files.map((e) {
      localCreateMeetingModel.value.meetingMedia!
          .add(LocalPostMediaModel(mediaType: MediaTypeEnum.image, mediaFile: File(e.path)));
    }).toList();
    update();
  }

  returnItemCountForMeetingMedia() {
    if ((localCreateMeetingModel.value.meetingMedia?.length ?? 0) +
            (localCreateMeetingModel.value.previousMedia?.length ?? 0) <
        4) {
      return ((localCreateMeetingModel.value.meetingMedia?.length ?? 0) +
          (localCreateMeetingModel.value.previousMedia?.length ?? 0) +
          1);
    } else {
      return ((localCreateMeetingModel.value.meetingMedia?.length ?? 0) +
          (localCreateMeetingModel.value.previousMedia?.length ?? 0));
    }
  }

  functionToDisplayMediaFromPreviousListOrCurrentMediaList(int index) {
    if ((localCreateMeetingModel.value.previousMedia?.length ?? 0) > index) {
      return true;
    } else {
      return false;
    }
  }

  ///Open Calender
  DateTime selectedDate = DateTime.now();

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
      meetingDate.text = toShow;
      addUpMeetingDataToLocalModel(formattedDate, AddMeetingEnums.date);

      update();
    }
  }

  ///Open TimePicker
  Future<void> openTimePicker(BuildContext context, bool isStart) async {
    final TimeOfDay? time = await showTimePicker(
      context: context,
      initialTime: TimeOfDay.now(),
      initialEntryMode: TimePickerEntryMode.dial,
      orientation: Orientation.portrait,
      builder: (BuildContext context, Widget? child) {
        return Theme(
          data: Theme.of(context).copyWith(
              materialTapTargetSize: MaterialTapTargetSize.padded,
              unselectedWidgetColor: AppColors.white,
              colorScheme: const ColorScheme.light(
                  primary: AppColors.primary,
                  surface: AppColors.white,
                  onSurface: AppColors.generalPrimary,
                  onPrimary: AppColors.white,
                  secondary: AppColors.generalPrimary,
                  onSecondary: AppColors.generalPrimary,
                  background: AppColors.background,
                  onBackground: AppColors.white)),
          child: Directionality(
            textDirection: TextDirection.ltr,
            child: MediaQuery(
              data: MediaQuery.of(context).copyWith(
                alwaysUse24HourFormat: false,
              ),
              child: child!,
            ),
          ),
        );
      },
    );
    if (time != null) {
      if (isStart) {
        startTime.text = time.format(context);
        addUpMeetingDataToLocalModel(
            functionToFormatTheTime(time, context, null), AddMeetingEnums.startTime);
      } else {
        endTime.text = time.format(context);
        addUpMeetingDataToLocalModel(
            functionToFormatTheTime(time, context, null), AddMeetingEnums.endTime);
      }

      update();
    }
  }

  ///Check validation of create meeting
  checkValidationOnCreateMeeting() {
    if (localCreateMeetingModel.value.meetingAgenda != null &&
        localCreateMeetingModel.value.date != null &&
        localCreateMeetingModel.value.startTime != null &&
        localCreateMeetingModel.value.endTime != null &&
        localCreateMeetingModel.value.type != null &&
        (localCreateMeetingModel.value.type == "Physical"
            ? localCreateMeetingModel.value.venue != null
            : localCreateMeetingModel.value.meetingLink != null)) {
      return true;
    } else {
      return false;
    }
  }

  ///add/remove selected Member into Invitees list
  addSelectedMemberToInviteesList(GlobalMemberModel memberModel) {
    if (memberModel.isSelectedForInvites == true) {
      listOfInvitedMember?.add(memberModel);
      update();
    } else {
      listOfInvitedMember?.remove(memberModel);
      update();
    }
  }

  clearCreatingMeetingLocal() {
    localCreateMeetingModel.value = LocalMeetingModel(type: "Physical");
    meetingDate.clear();
    listOfInvitedMember?.clear();
    startTime.clear();
    endTime.clear();
    searchKeyword.clear();
    selectedDate = DateTime.now();
    update();
  }

  addListenerToManageScrolling({String? userId}) {
    meetingScrollController.addListener(() {
      if (meetingScrollController.position.maxScrollExtent ==
          meetingScrollController.position.pixels) {
        if (meetingPagination.currentPage! < meetingPagination.lastPage!) {
          getMeetingListApi(updatePage: true, userId: userId);
        }
      }
    });
  }

  addListenerToInvitedMeetingsScrollController() {
    meetingScrollController.addListener(() {
      if (invitedMeetingsScrollController.position.maxScrollExtent ==
          invitedMeetingsScrollController.position.pixels) {
        if (invitedMeetingsPagination.currentPage! < invitedMeetingsPagination.lastPage!) {
          getUserInvitedMeetingsListing(updatePage: true);
        }
      }
    });
  }

  updateMeetingDetailSeeMore(bool value) {
    meetingDetailSeeMore.value = value;
    update();
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//------------------------- Data Assignment to update meeting ------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  dataAssignmentToUpdateMeeting(GlobalMeetingModel meetingModel) {
    localCreateMeetingModel.value.id = meetingModel.id;
    localCreateMeetingModel.value.previousMedia = List<Medias>.from(meetingModel.attachments!
        .map((e) => e.toJson())
        .toList()
        .map((e) => Medias.fromJson(e))).toList();
    localCreateMeetingModel.value.meetingAgenda = meetingModel.meetingAgenda;
    localCreateMeetingModel.value.description = meetingModel.description;
    meetingDate.text = functionToFormatTheDate(meetingModel.date ?? "", [
      "dd",
      " ",
      "M",
    ]);
    startTime.text = formatMeetingTime(meetingModel.startTime ?? "00:00:00");
    endTime.text = formatMeetingTime(meetingModel.endTime ?? "00:00:00");
    localCreateMeetingModel.value.endTime = meetingModel.endTime;
    localCreateMeetingModel.value.startTime = meetingModel.startTime;
    localCreateMeetingModel.value.date = meetingModel.date;
    localCreateMeetingModel.value.meetingLink = meetingModel.meetingLink;
    localCreateMeetingModel.value.type = meetingModel.meetingLink != null ? "Online" : "Physical";
    localCreateMeetingModel.value.venue = meetingModel.meetingVenue?.address;
    localCreateMeetingModel.value.venueController =
        TextEditingController(text: meetingModel.meetingVenue?.address ?? "");
    update();
    Get.toNamed(routeCreateMeeting);
  }

  ///meeting members data assignment
  ///
  meetingMembersDataAssignment(List<MeetingMembers> meetingMembers) {
    if (Get.isRegistered<MemberController>()) {
      listOfInvitedMember = [];
      MemberController memberController = Get.find<MemberController>();
      if (memberController.globalMemberList?.isNotEmpty ?? false) {
        for (MeetingMembers member in meetingMembers) {
          memberController.globalMemberList?.every((element) {
            if (element.id == member.id) {
              element.isSelectedForInvites = true;
              listOfInvitedMember?.add(element);
            }
            return true;
          });
        }
      }

      if (memberController.volunteersList?.isNotEmpty ?? false) {
        for (MeetingMembers member in meetingMembers) {
          memberController.volunteersList?.every((element) {
            if (element.id == member.id) {
              element.isSelectedForInvites = true;
            }
            return true;
          });
        }
      }
      memberController.update();
      update();
    }
  }

/*

  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//---------------------------- Remote requests local effects ---------------------------\\
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  createUpdateMeetingEffect(GeneralResponseModel response) {
    Util.dismiss();
    if (localCreateMeetingModel.value.id != null) {
      updateMeetingEffect(response);
    } else {
      globalMeetingList?.insert(0, GlobalMeetingModel.fromJson(response.data));
      if (isExpired(GlobalMeetingModel.fromJson(response.data).date,
          GlobalMeetingModel.fromJson(response.data).endTime)) {
        pastMeetings ??= [];
        pastMeetings?.insert(0, GlobalMeetingModel.fromJson(response.data));
      } else {
        upComingMeetings ??= [];
        upComingMeetings?.insert(0, GlobalMeetingModel.fromJson(response.data));
      }
      Get.toNamed(routeInvitationSentSuccess);
      update();
    }
    clearCreatingMeetingLocal();
  }

  ///local function to handle update meeting locally
  ///
  ///
  ///
  ///

  updateMeetingEffect(GeneralResponseModel response) {
    if (globalMeetingList?.isNotEmpty ?? false) {
      int? index = globalMeetingList!
          .indexWhere((element) => element.id == GlobalMeetingModel.fromJson(response.data).id);
      if (index != -1) {
        globalMeetingList!.removeAt(index);
        globalMeetingList!.insert(index, GlobalMeetingModel.fromJson(response.data));
      }
    }
    if (upComingMeetings?.isNotEmpty ?? false) {
      int? index = upComingMeetings!
          .indexWhere((element) => element.id == GlobalMeetingModel.fromJson(response.data).id);
      if (index != -1) {
        upComingMeetings!.removeAt(index);
        upComingMeetings!.insert(index, GlobalMeetingModel.fromJson(response.data));
      }
    }
    if (pastMeetings?.isNotEmpty ?? false) {
      int? index = pastMeetings!
          .indexWhere((element) => element.id == GlobalMeetingModel.fromJson(response.data).id);
      if (index != -1) {
        pastMeetings!.removeAt(index);
        pastMeetings!.insert(index, GlobalMeetingModel.fromJson(response.data));
      }
    }
    getMeetingDetails(GlobalMeetingModel.fromJson(response.data).id!);
    update();
    Get.back();
    Get.back();
  }

  ///filter out meetings listing on the base of time
  ///
  ///
  functionToFilterOutMeetingsData(GeneralResponseModel response, bool updatePage) {
    try {
      if (updatePage) {
        upComingMeetings ??= [];
        pastMeetings ??= [];
        globalMeetingList ??= [];
        globalMeetingList?.addAll(List<GlobalMeetingModel>.from(
                response.data.map((e) => GlobalMeetingModel.fromJson(e)))
            .where((element) => element.createdBy == Get.find<UserController>().userModel.value.id!)
            .toList());
        upComingMeetings?.addAll(
            List<GlobalMeetingModel>.from(response.data.map((e) => GlobalMeetingModel.fromJson(e)))
                .where((element) =>
                    element.createdBy != Get.find<UserController>().userModel.value.id! &&
                    isExpired(element.date, element.endTime) == false)
                .toList());
        pastMeetings?.addAll(
            List<GlobalMeetingModel>.from(response.data.map((e) => GlobalMeetingModel.fromJson(e)))
                .where((element) =>
                    element.createdBy != Get.find<UserController>().userModel.value.id! &&
                    isExpired(element.date, element.endTime) == true)
                .toList());
      } else {
        globalMeetingList = List<GlobalMeetingModel>.from(
                response.data.map((e) => GlobalMeetingModel.fromJson(e)))
            .where((element) => element.createdBy == Get.find<UserController>().userModel.value.id!)
            .toList();
        upComingMeetings =
            List<GlobalMeetingModel>.from(response.data.map((e) => GlobalMeetingModel.fromJson(e)))
                .where((element) => isExpired(element.date, element.endTime) == false)
                .toList();
        pastMeetings =
            List<GlobalMeetingModel>.from(response.data.map((e) => GlobalMeetingModel.fromJson(e)))
                .where((element) => isExpired(element.date, element.endTime) == true)
                .toList();
      }
    } catch (e) {
      log("Exception in meetings data filtration on the base of expiration => ${e.toString()}");
    }

    update();
  }

/*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------Meeting REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///create New Meeting
  ///
  Future<GeneralResponseModel?> createNewMeetingApi() async {
    Util.showLoading(AppTexts.pleaseWait);
    if (localCreateMeetingModel.value.deletedMedia?.isNotEmpty ?? false) {
      await Get.find<CommonApiController>()
          .deleteMediaRequestFunction(localCreateMeetingModel.value.deletedMedia ?? []);
    }
    GeneralResponseModel? generalResponseModel = await MeetingRepository().createMeetingRepo(
        localCreateMeetingModel.value,
        "${Get.find<PartyController>().myPartyDetails?.page?.user?.id} ");
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);
      globalMeetingList ??= [];
      createUpdateMeetingEffect(generalResponseModel);
      globalMeetingList?.last.meetingHost = Get.find<UserController>().userModel.value;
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

  getMeetingListApi({
    bool updatePage = false,
    String? userId,
  }) async {
    try {
      if (updatePage == true) {
        meetingPagination.currentPage = meetingPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel = await MeetingRepository().getMeetingListRepo(
          queryParams: ApiHelper.getMeetingQueryParam(
        userId: userId,
        page: meetingPagination.currentPage,
        perPage: 15,
      ));
      if (generalResponseModel?.status?.success == true) {
        functionToFilterOutMeetingsData(generalResponseModel!, updatePage);
        if (generalResponseModel.globalPaginationModel != null) {
          meetingPagination = generalResponseModel.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get meeting list => ${e.toString()}");
    }
    globalMeetingList ??= [];
    upComingMeetings ??= [];
    pastMeetings ??= [];
    update();
  }

  ///get user's invited meetings listing
  ///
  ///
  getUserInvitedMeetingsListing({
    bool updatePage = false,
  }) async {
    try {
      if (updatePage == true) {
        invitedMeetingsPagination.currentPage = invitedMeetingsPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel = await MeetingRepository().getMeetingListRepo(
          queryParams: ApiHelper.getMeetingQueryParam(
        page: invitedMeetingsPagination.currentPage,
        perPage: 15,
      ));
      if (generalResponseModel?.status?.success == true) {
        if (updatePage == false) {
          upComingMeetings = List<GlobalMeetingModel>.from(
                  generalResponseModel?.data.map((e) => GlobalMeetingModel.fromJson(e)))
              .where((element) =>
                  element.createdBy != Get.find<UserController>().userModel.value.id! &&
                  isExpired(element.date!, element.endTime) == false)
              .toList();
          pastMeetings = List<GlobalMeetingModel>.from(
                  generalResponseModel?.data.map((e) => GlobalMeetingModel.fromJson(e)))
              .where((element) =>
                  element.createdBy != Get.find<UserController>().userModel.value.id! &&
                  isExpired(element.date!, element.endTime) == true)
              .toList();
          update();
        } else {
          upComingMeetings ??= [];
          pastMeetings ??= [];
          upComingMeetings?.addAll(List<GlobalMeetingModel>.from(
                  generalResponseModel?.data.map((e) => GlobalMeetingModel.fromJson(e)))
              .where((element) =>
                  element.createdBy != Get.find<UserController>().userModel.value.id! &&
                  isExpired(element.date, element.endTime) == false)
              .toList());
          pastMeetings?.addAll(List<GlobalMeetingModel>.from(
                  generalResponseModel?.data.map((e) => GlobalMeetingModel.fromJson(e)))
              .where((element) =>
                  element.createdBy != Get.find<UserController>().userModel.value.id! &&
                  isExpired(element.date, element.endTime) == true)
              .toList());
          update();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          invitedMeetingsPagination = generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get meeting list => ${e.toString()}");
    }
    upComingMeetings ??= [];
    pastMeetings ??= [];
    update();
  }

  ///get meeting details request
  getMeetingDetails(int meetingId) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await MeetingRepository().getMeetingDetailRepo(meetingId.toString());
      if (generalResponseModel?.status?.success == true) {
        meetingDetails = GlobalMeetingModel.fromJson(generalResponseModel!.data);
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get meeting detail => ${e.toString()}");
    }
    meetingDetails ??= GlobalMeetingModel();
    update();
  }

  ///delete meeting Request
  deleteMeetingRequest(int meetingId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await MeetingRepository().removeMeetingListRepo(meetingId.toString());
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        Util.dismiss();
        Get.back();
        globalMeetingList?.removeWhere((element) => element.id == meetingId);
        upComingMeetings?.removeWhere((element) => element.id == meetingId);
        pastMeetings?.removeWhere((element) => element.id == meetingId);
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("exception in delete meeting request => ${e.toString()}");
    }
    Util.dismiss();
    update();
  }

  ///controller function to meeting minutes to all invitees
  sendMeetingMinutesRequest(int meetingId, String minutesOfMeeting) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await MeetingRepository().sendMeetingMinutesRepo(meetingId.toString(), minutesOfMeeting);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        meetingMinutes = null;
        getMeetingDetails(meetingId);
        Util.dismiss();
        Get.back();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("exception in send minutes of meeting request => ${e.toString()}");
    }
    Util.dismiss();
    update();
  }
}
