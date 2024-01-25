import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';

class DeleteEventMaintainFunctions {
  static deleteEventMaintainFunctions(int eventId) {
    deleteEventReflectionOnEventsListing(eventId);
    deleteEventReflectionOnEventsDetails(eventId);
    deleteEventReflectionOnSearch(eventId);
  }

  ///delete event reflection on events details
  ///
  static deleteEventReflectionOnEventsDetails(int eventId) {
    if (Get.isRegistered<EventController>()) {
      EventController eventController = Get.find<EventController>();
      if (eventController.eventsDetails.isNotEmpty) {
        eventController.eventsDetails.removeWhere((element) => element.eventId == eventId);
        eventController.update();
      }
    }
  }

  ///delete event reflection on events listing
  ///
  static deleteEventReflectionOnEventsListing(int eventId) {
    if (Get.isRegistered<EventController>()) {
      EventController eventController = Get.find<EventController>();
      if (eventController.eventsDataListing.isNotEmpty) {
        eventController.eventsDataListing.every((element) {
          element.events?.removeWhere((element) => element.id == eventId);
          return true;
        });
        eventController.update();
      }
    }
  }

  ///delete event reflection on search
  ///
  static deleteEventReflectionOnSearch(int eventId) {
    if (Get.isRegistered<DiscoverSearchController>()) {
      DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
      if (discoverSearchController.discoverSearchModel?.suggestedEvent?.isNotEmpty ?? false) {
        discoverSearchController.discoverSearchModel?.suggestedEvent
            ?.removeWhere((element) => element.eventModel?.id == eventId);
        discoverSearchController.update();
      }
    }
  }
}
