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
import 'package:select_elect/helpers/app_assets.dart';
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
  List<GlobalMeetingModel>? userMeetingsList;
  GlobalMeetingModel? meetingDetails;
  String? meetingMinutes;
  GlobalPaginationModel meetingPagination = GlobalPaginationModel();
  GlobalPaginationModel invitedMeetingsPagination = GlobalPaginationModel();
  ScrollController manageMeetingScrollController = ScrollController();
  ScrollController managePastMeetingScrollController = ScrollController();
  ScrollController manageUpcomingMeetingScrollController = ScrollController();
  ScrollController userPastMeetingsScrollController = ScrollController();
  ScrollController userUpcomingMeetingsScrollController = ScrollController();
  TextEditingController meetingDate = TextEditingController();
  TextEditingController startTime = TextEditingController();
  TextEditingController endTime = TextEditingController();
  RxBool selectAll = false.obs;
  GlobalKey<FormState> createMeetingFormKey = GlobalKey();
  RxBool isPrivate = false.obs;
  TextEditingController searchKeyword = TextEditingController();
  RxBool meetingDetailSeeMore = false.obs;
  RxBool meetingMeetingSeeMore = false.obs;
  bool isLoadingMoreData = false;

  @override
  void onInit() {
    if (Get.isRegistered<PartyController>()) {
      getMeetingListApi(userId: Get.find<PartyController>().partyDetail!.page!.user!.id.toString());
      addListenerToManageScrolling(
          userId: Get.find<PartyController>().partyDetail!.page!.user!.id.toString());
      addListenerToManagePastScrolling(
          userId: Get.find<PartyController>().partyDetail!.page!.user!.id.toString());
      addListenerToManageUpcomingScrolling(
          userId: Get.find<PartyController>().partyDetail!.page!.user!.id.toString());
    } else {
      getUserInvitedMeetingsListing();
      addListenerToInvitedMeetingsScrollController();
    }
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
        5) {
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

  ///meeting details pop up menu button
  ///
  meetingPopUpMenuButton(GlobalMeetingModel meetingDetails) {
    if (isExpired(meetingDetails.date, meetingDetails.endTime)) {
      return const [
        [
          AppTexts.deleteMeeting,
          AppAssets.delete,
        ],
      ];
    } else {
      return const [
        [
          AppTexts.editMeeting,
          AppAssets.editPencilWhite,
        ],
        [
          AppTexts.deleteMeeting,
          AppAssets.delete,
        ],
      ];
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
    manageMeetingScrollController.addListener(() async {
      if (manageMeetingScrollController.position.maxScrollExtent ==
          manageMeetingScrollController.position.pixels) {
        if (meetingPagination.currentPage! < meetingPagination.lastPage!) {
          await getMeetingListApi(updatePage: true, userId: userId);
        }
      }
    });
  }

  addListenerToManageUpcomingScrolling({String? userId}) {
    manageUpcomingMeetingScrollController.addListener(() async {
      if (manageUpcomingMeetingScrollController.position.maxScrollExtent ==
          manageUpcomingMeetingScrollController.position.pixels) {
        if (meetingPagination.currentPage! < meetingPagination.lastPage!) {
          await getMeetingListApi(updatePage: true, userId: userId);
        }
      }
    });
  }

  addListenerToManagePastScrolling({String? userId}) {
    managePastMeetingScrollController.addListener(() async {
      if (managePastMeetingScrollController.position.maxScrollExtent ==
          managePastMeetingScrollController.position.pixels) {
        if (meetingPagination.currentPage! < meetingPagination.lastPage!) {
          await getMeetingListApi(updatePage: true, userId: userId);
        }
      }
    });
  }

  addListenerToInvitedMeetingsScrollController() {
    userPastMeetingsScrollController.addListener(() async {
      if (userPastMeetingsScrollController.position.maxScrollExtent ==
          userPastMeetingsScrollController.position.pixels) {
        if (invitedMeetingsPagination.currentPage! < invitedMeetingsPagination.lastPage!) {
          log("add listener to user meetings scrolling");
          await getUserInvitedMeetingsListing(updatePage: true);
        }
      }
    });
    userUpcomingMeetingsScrollController.addListener(() async {
      if (userUpcomingMeetingsScrollController.position.maxScrollExtent ==
          userUpcomingMeetingsScrollController.position.pixels) {
        if (invitedMeetingsPagination.currentPage! < invitedMeetingsPagination.lastPage!) {
          log("add listener to user meetings scrolling");
          await getUserInvitedMeetingsListing(updatePage: true);
        }
      }
    });
  }

  updateMeetingDetailSeeMore(bool value) {
    meetingDetailSeeMore.value = value;
    update();
  }

  updateMeetingMinutesSeeMore(bool value) {
    meetingMeetingSeeMore.value = value;
    update();
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//------------------------- Data Assignment to update meeting ------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  dataAssignmentToUpdateMeeting(GlobalMeetingModel meetingModel) {
    localCreateMeetingModel.value.id = meetingModel.id;
    localCreateMeetingModel.value.deletedMedia = null;
    localCreateMeetingModel.value.previousMedia = null;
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
        globalMeetingList ??= [];
        globalMeetingList?.addAll(
            List<GlobalMeetingModel>.from(response.data.map((e) => GlobalMeetingModel.fromJson(e)))
                .toList());
      } else {
        globalMeetingList =
            List<GlobalMeetingModel>.from(response.data.map((e) => GlobalMeetingModel.fromJson(e)))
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
      selectAll.value = false;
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
    if (updatePage) {
      isLoadingMoreData = showLoadingOnGettingMoreData(updatePage);
      update();
    }
    try {
      GeneralResponseModel? generalResponseModel = await MeetingRepository().getMeetingListRepo(
          queryParams: ApiHelper.getMeetingQueryParam(
        userId: userId,
        page: updatePage ? meetingPagination.currentPage! + 1 : 1,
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
    isLoadingMoreData = false;
    globalMeetingList ??= [];

    update();
  }

  ///get user's invited meetings listing
  ///
  ///
  getUserInvitedMeetingsListing({
    bool updatePage = false,
  }) async {
    try {
      if (updatePage) {
        isLoadingMoreData = showLoadingOnGettingMoreData(updatePage);
        update();
      }
      GeneralResponseModel? generalResponseModel = await MeetingRepository().getMeetingListRepo(
          queryParams: ApiHelper.getMeetingQueryParam(
        page: updatePage ? invitedMeetingsPagination.currentPage! + 1 : 1,
        perPage: 15,
      ));
      if (generalResponseModel?.status?.success == true) {
        if (updatePage == false) {
          userMeetingsList = List<GlobalMeetingModel>.from(
              generalResponseModel?.data.map((e) => GlobalMeetingModel.fromJson(e))).toList();
        } else {
          userMeetingsList ??= [];
          userMeetingsList?.addAll(List<GlobalMeetingModel>.from(
              generalResponseModel?.data.map((e) => GlobalMeetingModel.fromJson(e))).toList());
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          invitedMeetingsPagination = generalResponseModel!.globalPaginationModel!;
        }
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get meeting list => ${e.toString()}");
    }
    isLoadingMoreData = false;
    userMeetingsList ??= [];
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
    meetingDetails ??= GlobalMeetingModel(meetingMembers: []);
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
