import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/local_meeting_model.dart';

class MeetingController extends GetxController {
  Rx<LocalMeetingModel> localCreateMeetingModel = LocalMeetingModel().obs;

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
}
