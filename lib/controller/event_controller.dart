import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/add_event/local_add_event.dart';

class EventController extends GetxController {
  ScrollController? meetingProfileScrollController = ScrollController();
  RxInt currentStep = 1.obs;
  GlobalKey<FormState> eventDetailFormKey = GlobalKey();
  GlobalKey<FormState> eventScheduleFormKey = GlobalKey();
  Rx<LocalAddEvent> localAddEvent = LocalAddEvent().obs;

  String? checkForAddNewEvent() {
    if (currentStep.value == 1 || currentStep.value == 2) {
      return AppTexts.next;
    } else if (currentStep.value == 3) {
      return AppTexts.submit;
    }

    return null;
  }

  updateStep(int step) {
    if (step > 0 && step <= 8) {
      currentStep.value = step;
      update();
    }
  }

  bool validateEventDetailsForm() {
    if (eventDetailFormKey.currentState!.validate()) {
      eventDetailFormKey.currentState!.save();
      return true;
    } else {
      return false;
    }
  }

  addUpEventDetailToLocalModel(dynamic value, AddEventDetailEnum addEventDetailEnum) {
    switch (addEventDetailEnum) {
      case AddEventDetailEnum.name:
        localAddEvent.value.eventName = value;
        update();
        break;
      case AddEventDetailEnum.category:
        localAddEvent.value.category = value;
        update();
        break;
      case AddEventDetailEnum.partyAffiliation:
        localAddEvent.value.partyAffiliation = value;
        update();
        break;

      case AddEventDetailEnum.location:
        localAddEvent.value.location = value;
        update();
        break;
      case AddEventDetailEnum.politicalLevel:
        localAddEvent.value.politicalLevel = value;
        update();
        break;
      case AddEventDetailEnum.description:
        localAddEvent.value.description = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $addEventDetailEnum----->");
        }
    }
  }

  addUpEventScheduleToLocalModel(
      dynamic value, AddEventScheduleEnum addEventScheduleEnum) {
    switch (addEventScheduleEnum) {
      case AddEventScheduleEnum.startDate:
        localAddEvent.value.startDate = value;
        update();
        break;
      case AddEventScheduleEnum.endDate:
        localAddEvent.value.endDate = value;
        update();
        break;
      case AddEventScheduleEnum.startTime:
        localAddEvent.value.startTime = value;
        update();
        break;

      case AddEventScheduleEnum.endTime:
        localAddEvent.value.endTime = value;
        update();
        break;
      default:
        {
          log("<-----in default section----->");
          log("<-----Invalid enum type => $addEventScheduleEnum----->");
        }
    }
  }
}
