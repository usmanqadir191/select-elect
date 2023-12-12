import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/local/add_event/local_add_event.dart';
import 'package:select_elect/repositories/event_repository.dart';
import 'package:select_elect/utils/util.dart';

class EventController extends GetxController {
  ScrollController? meetingProfileScrollController = ScrollController();
  RxInt currentStep = 1.obs;
  GlobalKey<FormState> eventDetailFormKey = GlobalKey();
  GlobalKey<FormState> eventScheduleFormKey = GlobalKey();
  Rx<LocalAddEvent> localAddEvent = LocalAddEvent().obs;
  GlobalPaginationModel eventsListingPagination = GlobalPaginationModel();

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

  addUpEventDetailToLocalModel(
      dynamic value, AddEventDetailEnum addEventDetailEnum) {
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

/*
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
  //---------------------------  EVENT REPO/API FUNCTIONS    ---------------------------\\
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
*/

  ///create New Event
  ///
  ///Controller function to create new event
  Future<GeneralResponseModel?> createNewEvent(
      LocalAddEvent localAddEvent, int userId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await EventRepository()
          .createEventRepo(localAddEvent, userId.toString());
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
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
    } catch (e) {
      log("Exception in create event request => ${e.toString()}");
    }
    return null;
  }

  ///Function to get events listing
  ///
  /// Controller function to get events listing of any user or page
  getEventsListingRequest(
    String id, {
    bool updatePage = false,
  }) async {
    try {
      if (updatePage == true) {
        eventsListingPagination.currentPage =
            eventsListingPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel =
          await EventRepository().getEventsListingRepo(id);
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          ///TODO of events listing parsing if update page is true
          update();
        } else {
          ///TODO of events listing parsing if update page is false
          update();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          eventsListingPagination =
              generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get events list => ${e.toString()}");
    }

    ///TODO of make the events list empty if is null
    update();
  }

  ///Get event details
  ///
  ///Controller function to get event detail
  getEventDetails(int eventId) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await EventRepository().getEventDetailRepo(eventId.toString());
      if (generalResponseModel?.status?.success == true) {
        ///TODO of event's detail parsing after getting
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get event's detail => ${e.toString()}");
    }

    ///TODO of setting event's detail empty if detail is gotten
    update();
  }

  ///delete meeting Request
  ///
  ///Controller function to delete event
  deleteEventRequest(int eventId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await EventRepository().deleteEventRepo(eventId.toString());
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        Util.dismiss();

        ///TODO of parsing delete event
        Get.back();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("exception in delete event request => ${e.toString()}");
    }
    Util.dismiss();
    update();
  }
}
