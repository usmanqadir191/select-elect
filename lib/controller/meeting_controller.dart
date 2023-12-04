import 'dart:developer';
import 'dart:io';

import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/helpers/app_colors.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_member_model.dart';
import 'package:select_elect/model/local/local_meeting_model.dart';
import 'package:select_elect/model/local/local_post_media.dart';
import 'package:select_elect/repositories/meeting_repository.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class MeetingController extends GetxController {
  Rx<LocalMeetingModel> localCreateMeetingModel = LocalMeetingModel().obs;
  List<GlobalMemberModel>? listOfInvitedMember = [];
  TextEditingController meetingDate = TextEditingController();
  TextEditingController startTime = TextEditingController();
  TextEditingController endTime = TextEditingController();
  RxBool selectAll = false.obs;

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
      localCreateMeetingModel.value.meetingMedia!.add(
          LocalPostMediaModel(mediaType: MediaTypeEnum.image, mediaFile: File(e.path)));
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
    if ((localCreateMeetingModel.value.meetingMedia?.length ?? 0) > index) {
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
            functionToFormatTheTime(time, context), AddMeetingEnums.startTime);
        log("time-->${functionToFormatTheTime(time, context)}");
        log("time-->${time.format(context)}");
      } else {
        endTime.text = time.format(context);
        addUpMeetingDataToLocalModel(
            functionToFormatTheTime(time, context), AddMeetingEnums.endTime);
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
      log("add");
      listOfInvitedMember?.add(memberModel);
      update();
      log("length--> ${listOfInvitedMember?.length}");
    } else {
      log("removed");
      listOfInvitedMember?.remove(memberModel);
      update();
      log("length--> ${listOfInvitedMember?.length}");
    }
  }

  clearCreatingMeetingLocal() {
    localCreateMeetingModel.value = LocalMeetingModel();
    meetingDate.clear();
    listOfInvitedMember?.clear();
    startTime.clear();
    endTime.clear();
    selectedDate = DateTime.now();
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

    GeneralResponseModel? generalResponseModel = await MeetingRepository()
        .createMeetingRepo(localCreateMeetingModel.value,
            "${Get.find<PartyController>().myPartyDetails?.page?.user?.id} ");
    if (generalResponseModel?.status?.success == true) {
      Util.showToast(generalResponseModel!.status!.message!);

      // GlobalProductModel? productModel =
      //     GlobalProductModel.fromJson(generalResponseModel.data);

      clearCreatingMeetingLocal();
      Util.dismiss();
      Get.toNamed(routeInvitationSentSuccess);
      // Navigator.of(Get.context!).pop();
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
}
