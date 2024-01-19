import 'package:get/get.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/event_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class AddUpdateRemoveEventBannerImageFunctions {
  ///added image update function on events
  ///
  ///
  eventRemoveImageReflection(int id) {
    removeImageReflectionOnEventsListingAndDetails(id);
  }

  eventAddedImageReflection(int id, GeneralResponseModel response) {
    addedImageReflectionOnEventsListingAndDetails(id, response);
    removeImageReflectionOnEventsSearch(id);
  }

  ///added image update function on event details and events listing
  ///
  ///
  addedImageReflectionOnEventsListingAndDetails(int id, GeneralResponseModel response) {
    if (Get.isRegistered<EventController>()) {
      EventController eventController = Get.find<EventController>();
      if (response.data["banner_image_full_url"]?.toString().isNotEmpty ?? false) {
        if (eventController.eventsDetails.isNotEmpty) {
          eventController.eventsDetails.every((eventDetail) {
            eventDetail.eventDetails?.page?.bannerImage = response.data["banner_image_full_url"]
                .toString()
                .replaceAll(ApiHelper().imagesBaseUrl, "");
            return true;
          });
        }
        if (eventController.eventsDataListing.isNotEmpty) {
          eventController.eventsDataListing.every((eventsData) {
            eventsData.events?.every((element) {
              if (element.id == id) {
                element.page?.bannerImage = response.data["banner_image_full_url"]
                    .toString()
                    .replaceAll(ApiHelper().imagesBaseUrl, "");
              }
              return true;
            });
            return true;
          });
        }
        eventController.update();
      }
    }
  }

  ///remove image function on event details and events listing
  ///
  ///
  removeImageReflectionOnEventsListingAndDetails(int id) {
    if (Get.isRegistered<EventController>()) {
      EventController eventController = Get.find<EventController>();

      if (eventController.eventsDetails.isNotEmpty) {
        eventController.eventsDetails.every((eventDetail) {
          eventDetail.eventDetails?.page?.bannerImage = null;
          return true;
        });
      }
      if (eventController.eventsDataListing.isNotEmpty) {
        eventController.eventsDataListing.every((eventsData) {
          eventsData.events?.every((element) {
            if (element.id == id) {
              element.page?.bannerImage = null;
            }
            return true;
          });
          return true;
        });
      }
      eventController.update();
    }
  }

  ///remove image function on search events
  ///
  ///
  removeImageReflectionOnEventsSearch(int id) {
    if (Get.isRegistered<DiscoverSearchController>()) {
      DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();

      if (discoverSearchController.discoverSearchModel?.suggestedEvent?.isNotEmpty ?? false) {
        discoverSearchController.discoverSearchModel?.suggestedEvent?.every((eventDetail) {
          eventDetail.page?.bannerImage = null;
          return true;
        });
      }
      if (discoverSearchController.discoverMainModel?.suggestedEvent?.isNotEmpty ?? false) {
        discoverSearchController.discoverMainModel?.suggestedEvent?.every((eventsData) {
          if (eventsData.eventModel!.id == id) {
            eventsData.page?.bannerImage = null;
          }
          return true;
        });
      }
      discoverSearchController.update();
    }
  }

  ///remove image function on events see all
  ///
  ///
  removeImageReflectionOnEventsSeeAll(int id) {
    if (Get.isRegistered<DiscoverSearchController>()) {
      DiscoverSearchController discoverSearchController = Get.find<DiscoverSearchController>();
      if (discoverSearchController.suggestedEventsListing?.isNotEmpty ?? false) {
        discoverSearchController.suggestedEventsListing?.every((eventDetail) {
          eventDetail.page?.bannerImage = null;
          return true;
        });
      }
      discoverSearchController.update();
    }
  }
}
