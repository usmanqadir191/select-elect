import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';

class EventsGoingStatusUpdateFunctions {
  static updateEventGoingStatus(int id, int status) {
    updateStatusInSearchAndDiscover(id, status);
    updateEventGoingStatusInDiscoverSeeAll(id, status);
    updateEventGoingStatusInExplore(id, status);
    updateEventGoingStatusInGoing(id, status);
    updateEventGoingStatusInEventsDetails(id, status);
  }

  static updateStatusInSearchAndDiscover(int id, int status) {
    log("update going in discover");
    log("id => $id");
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    discoverSearchController.discoverSearchModel?.suggestedEvent?.every((element) {
      log("in if id => ${element.eventModel?.id}");
      if (element.eventModel?.id == id) {
        element.eventModel?.isGoing = status == 1 ? true : false;
      }
      return true;
    });

    ///updating going status in discover
    discoverSearchController.discoverMainModel?.suggestedEvent?.every((element) {
      log("in if id => ${element.eventModel?.id}");
      if (element.eventModel?.id == id) {
        element.eventModel?.isGoing = status == 1 ? true : false;
      }
      return true;
    });
    discoverSearchController.update();
  }

  ///updating going status in discover see all
  static updateEventGoingStatusInDiscoverSeeAll(int id, int status) {
    DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
    discoverSearchController.suggestedEventsListing?.every((element) {
      if (element.page?.pageableId == id) {
        element.eventModel?.isGoing = status == 1 ? true : false;
      }
      return true;
    });
    discoverSearchController.update();
  }

  ///updating going status in explore events
  static updateEventGoingStatusInExplore(int id, int status) {
    if (Get.isRegistered<EventController>()) {
      EventController eventController = Get.find<EventController>();
      eventController.exploreEventsListing?.every((element) {
        if (element.page?.pageableId == id) {
          element.isGoing = status == 1 ? true : false;
        }
        return true;
      });
      eventController.update();
    }
  }

  ///updating going status in explore events
  static updateEventGoingStatusInGoing(int id, int status) {
    if (Get.isRegistered<EventController>()) {
      EventController eventController = Get.find<EventController>();
      eventController.goingEventsListing?.every((element) {
        if (element.page?.pageableId == id && status == 0) {
          eventController.goingEventsListing?.remove(element);
        }
        return true;
      });
      eventController.update();
    }
  }

  ///updating going status in events details
  static updateEventGoingStatusInEventsDetails(int id, int status) {
    if (Get.isRegistered<EventController>()) {
      EventController eventController = Get.find<EventController>();
      if (eventController.eventsDetails.isNotEmpty) {
        eventController.eventsDetails.every((element) {
          if (element.eventDetails?.id == id) {
            element.eventDetails?.isGoing = status == 1 ? true : false;
            element.eventDetails?.totalGoing = status == 1
                ? (element.eventDetails?.totalGoing ?? 0) + 1
                : (element.eventDetails?.totalGoing ?? 0) - 1;
          }
          return true;
        });
      }
      eventController.update();
    }
  }
}
