import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/local/add_event/local_add_event.dart';
import 'package:select_elect/model/local/history_models/events_data.dart';
import 'package:select_elect/repositories/event_repository.dart';
import 'package:select_elect/utils/util.dart';

class EventController extends GetxController {
  ScrollController? meetingProfileScrollController = ScrollController();
  RxInt currentStep = 1.obs;
  int? userId;
  List<GlobalEventModel>? exploreEventsListing;
  GlobalEventModel? eventDetails;
  GlobalKey<FormState> eventDetailFormKey = GlobalKey();
  GlobalKey<FormState> eventScheduleFormKey = GlobalKey();
  Rx<LocalAddEvent> localAddEvent = LocalAddEvent().obs;
  TextEditingController addressSearchController = TextEditingController();
  GlobalPaginationModel exploreEventsListingPagination =
      GlobalPaginationModel();
  ScrollController exploreEventsScrollController = ScrollController();
  TextEditingController eventStartDate = TextEditingController();
  TextEditingController eventEndDate = TextEditingController();
  TextEditingController startTime = TextEditingController();
  TextEditingController endTime = TextEditingController();

  List<EventsData> eventsDataListing = [];

  goToEvents(int userId, {int isPublic = 1, bool? isPage = false}) {
    eventsDataListing.add(EventsData(
        userId: userId,
        index: eventsDataListing.length,
        eventsPagination: GlobalPaginationModel(),
        eventsScrollController: ScrollController()));
    if (isPage == true) {
      Get.toNamed(routeEventScreen, arguments: eventsDataListing.length)
          ?.then((value) {
        eventsDataListing.removeLast();
        if (eventsDataListing.isEmpty) {
          Get.delete<EventController>();
        } else {
          userId = eventsDataListing.last.userId;
        }
        update();
      });
    } else {
      Get.toNamed(routeExploreEvent, arguments: eventsDataListing.length)
          ?.then((value) {
        eventsDataListing.removeLast();
        if (eventsDataListing.isEmpty) {
          Get.delete<EventController>();
        } else {
          userId = eventsDataListing.last.userId;
        }
        update();
      });
    }
    getEventsListingRequest(userId, updatePage: false, isPublic: 0);
    if (exploreEventsListing == null || exploreEventsListing!.isEmpty) {
      getEventsListingRequest(null, updatePage: false, isPublic: 1);
    }
  }

  String? checkForAddNewEvent() {
    if (currentStep.value == 1 || currentStep.value == 2) {
      return AppTexts.next;
    } else if (currentStep.value == 3) {
      return AppTexts.submit;
    }

    return null;
  }

  updateStep(int step) {
    if (step > 0 && step <= 4) {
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

  bool validateEventScheduleForm() {
    if (eventScheduleFormKey.currentState!.validate()) {
      eventScheduleFormKey.currentState!.save();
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
      GeneralResponseModel? generalResponseModel =
          await EventRepository().createEventRepo(localAddEvent, userId);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        eventsDataListing.last.events ??= [];
        eventsDataListing.last.events!
            .add(GlobalEventModel.fromJson(generalResponseModel.data));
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
    } catch (e) {
      log("Exception in create event request => ${e.toString()}");
    }
    return null;
  }

  ///Function to get events listing
  ///
  /// Controller function to get events listing of any user or page
  getEventsListingRequest(int? id,
      {bool updatePage = false, int isPublic = 1}) async {
    try {
      if (updatePage == true) {
        exploreEventsListingPagination.currentPage =
            exploreEventsListingPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel =
          await EventRepository().getEventsListingRepo(id, isPublic: isPublic);
      if (generalResponseModel?.status?.success == true) {
        if (isPublic == 1) {
          if (updatePage) {
            exploreEventsListing ??= [];
            exploreEventsListing?.addAll(List<GlobalEventModel>.from(
                generalResponseModel?.data
                    .map((e) => GlobalEventModel.fromJson(e))).toList());
          } else {
            exploreEventsListing = List<GlobalEventModel>.from(
                generalResponseModel?.data
                    .map((e) => GlobalEventModel.fromJson(e))).toList();
          }
          exploreEventsListingPagination =
              generalResponseModel!.globalPaginationModel!;
        } else {
          if (updatePage) {
            eventsDataListing.last.events ??= [];
            eventsDataListing.last.events?.addAll(List<GlobalEventModel>.from(
                generalResponseModel?.data
                    .map((e) => GlobalEventModel.fromJson(e))).toList());
          } else {
            eventsDataListing.last.events = List<GlobalEventModel>.from(
                generalResponseModel?.data
                    .map((e) => GlobalEventModel.fromJson(e))).toList();
          }
          eventsDataListing.last.eventsPagination =
              generalResponseModel!.globalPaginationModel ??
                  GlobalPaginationModel();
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
    eventsDataListing.last.events ??= [];
    exploreEventsListing ??= [];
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
        eventDetails = GlobalEventModel.fromJson(generalResponseModel!.data);
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get event's detail => ${e.toString()}");
    }
    eventDetails ??= GlobalEventModel();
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
