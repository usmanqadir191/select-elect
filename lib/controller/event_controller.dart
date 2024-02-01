import 'dart:developer';

import 'package:clipboard/clipboard.dart';
import 'package:date_format/date_format.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/app_config_controller.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_assets.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/local_data_maintain_functions/add_update_remove_profile_banner_images_locally/add_update_remove_event_banner_image.dart';
import 'package:select_elect/local_data_maintain_functions/events_going_ungoing_reflection.dart';
import 'package:select_elect/local_data_maintain_functions/events_local_data_maintain_functions/delete_event_maintain_functions.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_category_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/add_event/local_add_event.dart';
import 'package:select_elect/model/local/history_models/event_details_screen_model.dart';
import 'package:select_elect/model/local/history_models/events_data.dart';
import 'package:select_elect/model/local/local_report_model.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/repositories/event_repository.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class EventController extends GetxController {
  ScrollController? eventProfileScrollController = ScrollController();
  RxInt currentStep = 1.obs;
  int? userId;
  List<GlobalEventModel>? exploreEventsListing;
  List<GlobalEventModel>? goingEventsListing;
  GlobalKey<FormState> eventDetailFormKey = GlobalKey();
  GlobalKey<FormState> eventScheduleFormKey = GlobalKey();
  Rx<LocalAddEvent> localAddEvent = LocalAddEvent().obs;
  TextEditingController addressSearchController = TextEditingController();
  GlobalPaginationModel exploreEventsListingPagination = GlobalPaginationModel();
  GlobalPaginationModel goingEventsListingPagination = GlobalPaginationModel();
  ScrollController goingEventsScrollController = ScrollController();
  ScrollController exploreEventsScrollController = ScrollController();
  TextEditingController eventStartDate = TextEditingController();
  TextEditingController eventEndDate = TextEditingController();
  TextEditingController startTime = TextEditingController();
  TextEditingController endTime = TextEditingController();
  TextEditingController followersSearchController = TextEditingController();
  TextEditingController invitedFollowersSearch = TextEditingController();
  RxBool selectAll = false.obs;

  List<EventsData> eventsDataListing = [];
  List<EventDetailsScreenModel> eventsDetails = [];
  List<UserGlobal>? followers;
  List<UserGlobal>? searchedFollowers;
  List<UserGlobal> invitedFollowers = [];
  List<UserGlobal> searchedInvitedFollowers = [];

  bool isLoadingData = false;

  /*
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
  //----- Functions to go to events board of any user or profile or events details -----\\
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
*/

  ///Function to open events board
  ///
  ///function to open the events board of any page or User
  goToEvents(int userID, {int isPublic = 1, bool? isPage = false}) {
    userId = userID;
    eventsDataListing.add(EventsData(
        userId: userID,
        index: eventsDataListing.length,
        isPublic: isPublic == 1 ? true : false,
        eventsPagination: GlobalPaginationModel(),
        eventsScrollController: ScrollController()));
    if (isPage == true) {
      Get.toNamed(routeEventScreen, arguments: eventsDataListing.length - 1)?.then((value) {
        Future.delayed(const Duration(milliseconds: 500), () {
          eventsDataListing.removeLast();
          if (eventsDataListing.isEmpty) {
            Get.delete<EventController>();
          } else {
            userId = eventsDataListing.last.userId;
          }
          update();
        });
      });
    } else {
      Get.toNamed(routeExploreEvent, arguments: eventsDataListing.length - 1)?.then((value) {
        Future.delayed(const Duration(milliseconds: 150), () {
          eventsDataListing.removeLast();
          if (eventsDataListing.isEmpty) {
            Get.delete<EventController>();
          } else {
            userId = eventsDataListing.last.userId;
          }
        });
        update();
      });
    }
    getEventsListingRequest(userId, updatePage: false, isPublic: 0);
    if (userId == Get.find<UserController>().userModel.value.id) {
      if (exploreEventsListing == null || exploreEventsListing!.isEmpty) {
        getEventsListingRequest(null, updatePage: false, isPublic: 1);
      }
      if (goingEventsListing == null || goingEventsListing!.isEmpty) {
        getEventsListingRequest(null, updatePage: false, isGoing: 1);
      }
    }
    addListenerToGoingEventsListing();
    addListenerToMyEventsListing(eventsDataListing.length - 1);
    addListenerToExploreEvents();
  }

  ///event details more vert icon items
  ///
  eventDetailsMoreVertItems(GlobalEventModel event) {
    if (event.eventHost?.id == Get.find<UserController>().userModel.value.id) {
      if (isExpired(event.endDate, event.endTime)) {
        return [
          [AppTexts.share, AppAssets.share1],
          [AppTexts.copyLink, AppAssets.copy],
          [AppTexts.deleteEvent, AppAssets.deleteRedSvg],
        ];
      } else {
        return [
          [AppTexts.inviteFollowers, AppAssets.addUserSvg],
          [AppTexts.share, AppAssets.share1],
          [AppTexts.copyLink, AppAssets.copy],
          [AppTexts.editEvent, AppAssets.editPencilWhite],
          [AppTexts.deleteEvent, AppAssets.deleteRedSvg],
        ];
      }
    } else {
      return [
        [AppTexts.share, AppAssets.share1],
        [AppTexts.copyLink, AppAssets.copy],
        [AppTexts.report, AppAssets.reportWhiteSvg],
      ];
    }
  }

  ///event menu item selection on tap
  ///
  eventMenuItemSelectionOnTap(int value) async {
    if (value == 0) {
      if (eventsDetails.last.eventDetails!.eventHost?.id ==
              Get.find<UserController>().userModel.value.id &&
          !isExpired(
              eventsDetails.last.eventDetails!.endDate, eventsDetails.last.eventDetails!.endTime)) {
        getFollowersListingRequest(userId!, updatePage: false, type: PageTypeEnums.Event.name);
        invitedFollowers = [];
        invitedFollowers = List<UserGlobal>.from(
            (eventsDetails.last.eventDetails?.eventMembers?.map((e) => e.toJson()).toList() ?? [])
                .map((e) => UserGlobal.fromJson(e))).toList();
        Get.toNamed(routeInviteFollowers);
      } else {
        Uri? profileUrl = await generateDynamicLink();
        await shareIndent(eventsDetails.last.eventDetails?.title, "${profileUrl?.toString()}");
      }
    }
    if (value == 1) {
      if (eventsDetails.last.eventDetails!.eventHost?.id ==
              Get.find<UserController>().userModel.value.id &&
          !isExpired(
              eventsDetails.last.eventDetails!.endDate, eventsDetails.last.eventDetails!.endTime)) {
        Uri? profileUrl = await generateDynamicLink();
        await shareIndent(eventsDetails.last.eventDetails?.title, "${profileUrl?.toString()}");
      } else {
        Uri? profileUrl = await generateDynamicLink();
        FlutterClipboard.copy("${profileUrl?.toString()}").then((value) {
          Util.showToast("Copied");
        });
      }
    }
    if (value == 2 &&
        eventsDetails.last.eventDetails!.eventHost?.id !=
            Get.find<UserController>().userModel.value.id) {
      reportEventOnTap();
    } else if (value == 2 &&
        eventsDetails.last.eventDetails!.eventHost?.id ==
            Get.find<UserController>().userModel.value.id) {
      if (isExpired(
          eventsDetails.last.eventDetails!.endDate, eventsDetails.last.eventDetails!.endTime)) {
        Util.deletePoliticianPage(AppTexts.deleteEvent, AppTexts.areYouSureYouWantToDeleteEvent,
            () {
          Get.back();
          deleteEventRequest(eventsDetails.last.eventId);
        });
      } else {
        Uri? profileUrl = await generateDynamicLink();
        FlutterClipboard.copy("${profileUrl?.toString()}").then((value) {
          Util.showToast("Copied");
        });
      }
    }
    if (value == 3) {
      Get.find<EventController>()
          .updateEventDataAssignmentFunction(eventsDetails.last.eventDetails!);
    }
    if (value == 4) {
      Util.deletePoliticianPage(AppTexts.deleteEvent, AppTexts.areYouSureYouWantToDeleteEvent, () {
        Get.back();
        deleteEventRequest(eventsDetails.last.eventId);
      });
    }
  }

  ///report event on tap
  ///
  reportEventOnTap() {
    Get.back();
    Get.find<CommonApiController>().localReportModel = LocalReportModel();
    Get.find<CommonApiController>().localReportModel?.reportableId =
        eventsDetails.last.eventDetails!.page!.user!.id!;
    Get.find<CommonApiController>().localReportModel?.reportableType = ReportTypeEnums.Event.name;
    Get.find<CommonApiController>().localReportModel?.reportedToDetails =
        eventsDetails.last.eventDetails!.title;
    Get.find<CommonApiController>().update();
    Get.toNamed(routeReport, arguments: {"reportFrom": AppTexts.event});
  }

  ///generate dynamic link for event to share or copy
  ///
  generateDynamicLink() async {
    Uri? profileUrl = await generateDynamicLinkForPageProfile(
        eventsDetails.last.eventDetails?.id ?? 0,
        PageTypeEnums.Event,
        eventsDetails.last.eventDetails?.eventHost?.id !=
                Get.find<UserController>().userModel.value.id
            ? false
            : true,
        pageId: eventsDetails.last.eventDetails?.userId);
    return profileUrl;
  }

  ///add event on tap
  ///
  addEventOnTap(BuildContext context) async {
    if (checkForAddNewEvent() == AppTexts.next) {
      if (currentStep.value == 1 || currentStep.value == 2) {
        if (currentStep.value == 1) {
          if (validateEventDetailsForm()) {
            closeKeyBoard(context);
            if (addressSearchController.text.trim().isEmpty) {
              Util.showErrorSnackBar(AppTexts.addressIsRequired);
            } else {
              updateStep(currentStep.value + 1);
            }
          }
        } else if (currentStep.value == 2) {
          closeKeyBoard(context);
          if (validateEventScheduleForm()) {
            GeneralResponseModel? response = await createNewEvent(localAddEvent.value, userId!);
            if (response?.status?.success == true) {
              updateStep(currentStep.value + 1);
            }
          }
        } else {
          updateStep(currentStep.value + 1);
        }
      }
    } else {
      closeKeyBoard(context);
      uploadUpdateEventCOverPhoto();
    }
  }

  ///add update event's cover photo
  ///
  /// Function to add/update event's cover photo
  uploadUpdateEventCOverPhoto() async {
    if (localAddEvent.value.isUpdate == false) {
      if (localAddEvent.value.coverPhoto != null) {
        GeneralResponseModel? response =
            await uploadProfileAndBannerImagesRequest(localAddEvent.value);
        if (response?.status?.success == true) {
          currentStep.value = 1;
          Get.toNamed(routeEventAddedSuccess);
        }
      } else {
        currentStep.value = 1;
        Get.toNamed(routeEventAddedSuccess);
      }
    } else {
      if (localAddEvent.value.coverPhoto != null) {
        GeneralResponseModel? response =
            await uploadProfileAndBannerImagesRequest(localAddEvent.value);
        if (response?.status?.success == true) {
          currentStep.value = 1;
          clearAddNewLocalData();
          Get.back();
        }
      } else {
        currentStep.value = 1;
        clearAddNewLocalData();
        Get.back();
      }
    }
  }

  ///Function to open the event details
  ///
  goToEventDetail(int userID, int eventId, {int isPublic = 1}) {
    userId = userID;
    eventsDetails.add(EventDetailsScreenModel(
        userId: userID,
        eventId: eventId,
        index: eventsDetails.length,
        timelinePagination: GlobalPaginationModel(),
        timelineScrollController: ScrollController()));
    update();
    Get.toNamed(routeExploreEventDetail, arguments: eventsDetails.length - 1)?.then((value) {
      Future.delayed(const Duration(milliseconds: 400), () {
        eventsDetails.removeLast();
        if (eventsDetails.isNotEmpty) {
          userId = eventsDetails.last.userId;
        }
      });

      update();
    });
    getEventDetails(eventId, eventsDetails.length - 1, getRelatedData: true);
  }

  //       <------    End of events routing functions    ------->          \\

  /*
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
  //--------------------------- Listeners for events listing ---------------------------\\
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
*/

  ///adding scrolling listener to event's timeline
  ///listing scroll controller
  ///
  addListenerToEventsTimeline(int id, int index) {
    eventsDetails[index].timelineScrollController.addListener(() {
      if (eventsDetails[index].timelineScrollController.position.maxScrollExtent ==
          eventsDetails[index].timelineScrollController.position.pixels) {
        if (eventsDetails[index].timelinePagination.currentPage! <
            eventsDetails[index].timelinePagination.lastPage!) {
          getEventTimeline(id, updatePage: true);
        }
      }
    });
  }

  ///adding scrolling listener to going events listing
  ///listing scroll controller
  ///
  addListenerToGoingEventsListing() {
    goingEventsScrollController.addListener(() async {
      if (goingEventsScrollController.position.maxScrollExtent ==
          goingEventsScrollController.position.pixels) {
        if (goingEventsListingPagination.currentPage! < goingEventsListingPagination.lastPage!) {
          getEventsListingRequest(
            null,
            updatePage: true,
            isGoing: 1,
          );
        }
      }
    });
  }

  addListenerToExploreEvents() {
    exploreEventsScrollController.addListener(() async {
      if (exploreEventsScrollController.position.maxScrollExtent ==
          exploreEventsScrollController.position.pixels) {
        if (exploreEventsListingPagination.currentPage! <
            exploreEventsListingPagination.lastPage!) {
          await getEventsListingRequest(null, isPublic: 1, updatePage: true);
        }
      }
    });
  }

  ///adding scrolling listener to my events listing for user and pages
  ///listing scroll controller
  ///
  addListenerToMyEventsListing(int index) {
    eventsDataListing[index].eventsScrollController.addListener(() async {
      if (eventsDataListing[index].eventsScrollController.position.maxScrollExtent ==
          eventsDataListing[index].eventsScrollController.position.pixels) {
        if (eventsDataListing[index].eventsPagination.currentPage! <
            eventsDataListing[index].eventsPagination.lastPage!) {
          await getEventsListingRequest(eventsDataListing[index].userId,
              updatePage: true, isPublic: 0);
        }
      }
    });
  }

  //         <-----    End of events scrolling listeners    ------->          \\

  /*
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
  //----------------- Functions to maintain data for event creation --------------------\\
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
*/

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

  addUpEventScheduleToLocalModel(dynamic value, AddEventScheduleEnum addEventScheduleEnum) {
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

  ///on page view change function
  ///
  onPageViewChange(int page, GlobalTimelineModel? globalTimelineModel) {
    if (eventsDetails.isNotEmpty && (eventsDetails.last.eventTimeline?.isNotEmpty ?? false)) {
      int? index = eventsDetails.last.eventTimeline
          ?.indexWhere((element) => element.id == globalTimelineModel?.id);
      if (index != null && index != -1) {
        eventsDetails.last.eventTimeline![index].currentVisibleMedia = page + 1;
      }
      update();
    }
  }

  ///function to pick events cover picker
  ///
  ///change cover picture on tap
  ///
  pickCoverPicture() {
    localAddEvent.value = LocalAddEvent();
    Util.editProfilePicture(AppTexts.editCoverPicture, () async {
      await Util.pickImage(source: ImageSource.camera, getMultiImages: false).then((value) async {
        if (value != null) {
          localAddEvent.value.coverPhoto = await Util().cropImage(value[0], true, false);
          if (localAddEvent.value.coverPhoto != null &&
              localAddEvent.value.coverPhoto!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(localAddEvent.value, fromProfile: true);
          }

          //localPoliticianModel.value.coverPhoto = File(value[0].path);
        }
        Get.back();
      });
    }, () async {
      await Util.pickImage(source: ImageSource.gallery, getMultiImages: false).then((value) async {
        if (value != null) {
          localAddEvent.value.coverPhoto = await Util().cropImage(value[0], true, false);
          if (localAddEvent.value.coverPhoto != null &&
              localAddEvent.value.coverPhoto!.path.isNotEmpty) {
            uploadProfileAndBannerImagesRequest(localAddEvent.value, fromProfile: true);
          }
        }
        Get.back();
        return null;
      });
    }, removeOnTap: () {
      Get.back();
      Get.put(CommonApiController());
      Get.find<CommonApiController>().removePagesProfileOrBannerImagesRequest(
          eventsDetails.last.eventId, 0, 1, PageTypeEnums.Event);
    });
  }

  //    <----- End of events event's creation data maintain functions ------->    \\

  /*
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
  //-------------------  Data assignment functions to update event  --------------------\\
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
*/

  ///data assignment function to update event
  ///
  ///
  updateEventDataAssignmentFunction(GlobalEventModel eventData) {
    localAddEvent.value.id = eventData.id;
    localAddEvent.value.isUpdate = true;
    localAddEvent.value.eventName = eventData.title;
    localAddEvent.value.description = eventData.description;
    localAddEvent.value.coverPhotoURL = eventData.page?.bannerImage;
    if (eventData.category != null) {
      List<GlobalCategoryModel> categoriesList = Get.find<AppConfigController>()
          .eventCategoriesList
          .where((element) => element.id == eventData.category?.id)
          .toList();
      if (categoriesList.isNotEmpty) {
        localAddEvent.value.category = categoriesList.first;
      }
    }
    localAddEvent.value.location = eventData.eventVenue?.address;
    if (eventData.partyDetail != null) {
      List<GlobalPartyLevelModel> parties = Get.find<AppConfigController>()
          .partyAffiliations
          .where((element) => element.id == eventData.partyDetail?.id)
          .toList();
      if (parties.isNotEmpty) {
        localAddEvent.value.partyAffiliation = parties.first;
      }
    }
    addressSearchController = TextEditingController(text: localAddEvent.value.location);
    if (eventData.level != null) {
      localAddEvent.value.politicalLevel =
          GlobalPartyLevelModel.fromJson(eventData.level!.toJson());
    }
    if (eventData.level != null) {
      List<GlobalPartyLevelModel> politicalLevels = Get.find<AppConfigController>()
          .levels
          .where((element) => element.id == eventData.level?.id)
          .toList();
      if (politicalLevels.isNotEmpty) {
        localAddEvent.value.politicalLevel = politicalLevels.first;
      }
    }
    localAddEvent.value.startDate = eventData.startDate;
    localAddEvent.value.endDate = eventData.endDate;
    localAddEvent.value.startTime = TimeOfDay(
        hour: int.parse(eventData.startTime!.split(":").first),
        minute: int.parse(eventData.startTime!.split(":")[1]));
    localAddEvent.value.endTime = TimeOfDay(
        hour: int.parse(eventData.endTime!.split(":").first),
        minute: int.parse(eventData.endTime!.split(":")[1]));
    startTime.text = formatMeetingTime(eventData.startTime!);
    endTime.text = formatMeetingTime(eventData.endTime!);
    eventStartDate.text = functionToFormatTheDate(eventData.startDate!, [dd, " ", M, ", ", yyyy]);
    eventEndDate.text = functionToFormatTheDate(eventData.endDate!, [dd, " ", M, ", ", yyyy]);
    update();
    Get.toNamed(routeAddNewEvent);
  }

  ///update event local reflection on events listing
  ///
  ///
  updateEventReflectionOnEventsListing(int id, GeneralResponseModel response) {
    if (eventsDataListing.isNotEmpty) {
      eventsDataListing.every((eventProfile) {
        if (eventProfile.events?.isNotEmpty ?? false) {
          int? index = eventProfile.events?.indexWhere((element) => element.id == id);
          if (index != null && index != -1) {
            eventProfile.events?.removeAt(index);
            eventProfile.events?.insert(index, GlobalEventModel.fromJson(response.data));
          }
        }
        update();
        return true;
      });
    }
  }

  ///update event local reflection on events  details
  ///
  ///
  updateEventReflectionOnEventsDetails(int id, GeneralResponseModel response) {
    if (eventsDetails.isNotEmpty) {
      eventsDetails.every((eventDetail) {
        if (eventDetail.eventId == id) {
          eventDetail.eventDetails = GlobalEventModel.fromJson(response.data);
        }
        update();
        return true;
      });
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
  Future<GeneralResponseModel?> createNewEvent(LocalAddEvent eventData, int userId) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await EventRepository().createEventRepo(eventData, userId);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        if (eventData.id == null) {
          eventsDataListing.last.events ??= [];
          clearAddNewLocalData();
          localAddEvent.value.id = generalResponseModel.data['id'];
          localAddEvent.value.isUpdate = false;
          if (eventsDataListing.isNotEmpty) {
            eventsDataListing.last.events!
                .add(GlobalEventModel.fromJson(generalResponseModel.data));
          }
        } else {
          updateEventReflectionOnEventsListing(eventData.id!, generalResponseModel);
          updateEventReflectionOnEventsDetails(eventData.id!, generalResponseModel);
        }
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
      {bool updatePage = false, int isPublic = 1, int isGoing = 0}) async {
    try {
      int page = 1;
      if (updatePage == true) {
        isLoadingData = true;
        update();
        if (isGoing == 0) {
          page = exploreEventsListingPagination.currentPage! + 1;
        } else {
          page = goingEventsListingPagination.currentPage! + 1;
        }
      }
      GeneralResponseModel? generalResponseModel = await EventRepository()
          .getEventsListingRepo(id, isPublic: isPublic, isGoing: isGoing, page: page);
      if (generalResponseModel?.status?.success == true) {
        if (isPublic == 1) {
          if (updatePage) {
            if (isGoing == 0) {
              exploreEventsListing ??= [];
              exploreEventsListing?.addAll(List<GlobalEventModel>.from(
                  generalResponseModel?.data.map((e) => GlobalEventModel.fromJson(e))).toList());
            } else {
              goingEventsListing ??= [];
              goingEventsListing?.addAll(List<GlobalEventModel>.from(
                  generalResponseModel?.data.map((e) => GlobalEventModel.fromJson(e))).toList());
            }
          } else {
            if (isGoing == 0) {
              exploreEventsListing = List<GlobalEventModel>.from(
                  generalResponseModel?.data.map((e) => GlobalEventModel.fromJson(e))).toList();
            } else {
              goingEventsListing = List<GlobalEventModel>.from(
                  generalResponseModel?.data.map((e) => GlobalEventModel.fromJson(e))).toList();
            }
          }
          if (isGoing == 0) {
            exploreEventsListingPagination = generalResponseModel!.globalPaginationModel!;
          } else {
            goingEventsListingPagination = generalResponseModel!.globalPaginationModel!;
          }
        } else {
          if (updatePage) {
            eventsDataListing.last.events ??= [];
            eventsDataListing.last.events?.addAll(List<GlobalEventModel>.from(
                generalResponseModel?.data.map((e) => GlobalEventModel.fromJson(e))).toList());
          } else {
            eventsDataListing.last.events = List<GlobalEventModel>.from(
                generalResponseModel?.data.map((e) => GlobalEventModel.fromJson(e))).toList();
          }
          eventsDataListing.last.eventsPagination =
              generalResponseModel!.globalPaginationModel ?? GlobalPaginationModel();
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

    if (isPublic == 1) {
      if (isGoing == 1) {
        goingEventsListing ??= [];
      } else {
        exploreEventsListing ??= [];
      }
    } else {
      eventsDataListing.last.events ??= [];
    }
    isLoadingData = false;
    update();
  }

  ///Get event details
  ///
  ///Controller function to get event detail
  getEventDetails(int eventId, int? index, {bool getRelatedData = false}) async {
    try {
      GeneralResponseModel? generalResponseModel =
          await EventRepository().getEventDetailRepo(eventId.toString());
      if (generalResponseModel?.status?.success == true) {
        if (index == null) {
          return generalResponseModel;
        } else {
          eventsDetails.last.eventDetails = GlobalEventModel.fromJson(generalResponseModel!.data);
          if (getRelatedData == true) {
            addListenerToEventsTimeline(
                eventsDetails.last.eventDetails!.page!.user!.id!, eventsDetails.length - 1);
            getEventTimeline(eventsDetails.last.eventDetails!.page!.user!.id!);
          }
        }
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get event's detail => ${e.toString()}");
    }
    eventsDetails.last.eventDetails ??= GlobalEventModel();
    update();
  }

  ///delete event Request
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
        DeleteEventMaintainFunctions.deleteEventMaintainFunctions(eventId);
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

  ///Get Timeline listing
  ///
  /// Controller function to get events timeline
  getEventTimeline(int id, {bool? updatePage = false}) async {
    if (updatePage!) {
      isLoadingData = true;
      update();
    }
    GeneralResponseModel? generalResponseModel = await CommonApiController()
        .getTimelineRequestForAllTypeOfPages(id,
            updatePage: updatePage,
            pageNumber:
                updatePage ? ((eventsDetails.last.timelinePagination.currentPage ?? 0) + 1) : 1,
            isPublic: 0);
    if (generalResponseModel != null) {
      if (generalResponseModel.data != null) {
        if (updatePage) {
          eventsDetails.last.eventTimeline ??= [];
          eventsDetails.last.eventTimeline!.addAll(List<GlobalTimelineModel>.from(
                  generalResponseModel.data.map((element) => GlobalTimelineModel.fromJson(element)))
              .toList());
        } else {
          eventsDetails.last.eventTimeline = List<GlobalTimelineModel>.from(
                  generalResponseModel.data.map((element) => GlobalTimelineModel.fromJson(element)))
              .toList();
        }
        eventsDetails.last.timelinePagination =
            generalResponseModel.globalPaginationModel ?? GlobalPaginationModel();
      }
      eventsDetails.last.eventTimeline ??= [];
      isLoadingData = false;
      update();
    }
  }

  ///Send going quest
  ///
  /// Controller function to send going request for an event
  Future<bool?> sendEventGoingRequest(int id, int status) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await EventRepository().sendGoingRequestRepo(id, status);
      Util.dismiss();
      if (generalResponseModel?.status?.success == true) {
        EventsGoingStatusUpdateFunctions.updateEventGoingStatus(id, status);
        return true;
      } else {
        return false;
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in send going request for an event => ${e.toString()}");
      return false;
    }
  }

  ///add members to event
  ///
  ///Controller function to delete event
  Future<bool?> addMembersToEvent(int eventId, List<int> membersToInvite) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel =
          await EventRepository().addMembersToEvent(eventId, membersToInvite);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        Util.dismiss();
        Get.back();
        Get.back();
        return true;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("exception in add members to event => ${e.toString()}");
    }
    Util.dismiss();
    update();
    return null;
  }

  ///get followers listing
  ///
  getFollowersListingRequest(int id,
      {String? action = "Followers", String? type, bool? updatePage = false}) async {
    int currentPage = 1;
    if (updatePage!) {
      isLoadingData = true;
      update();
    }
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getStatesListingRepoFunction(ApiHelper().getCustomStatesListingParams(
              action: action, type: type, id: id, page: currentPage, perPage: 15));
      if (generalResponseModel?.status?.success == true) {
        if (updatePage) {
          followers ??= [];
          searchedFollowers ??= [];
          followers?.addAll(List<UserGlobal>.from(
              generalResponseModel!.data.map((element) => UserGlobal.fromJson(element))).toList());
          searchedFollowers = followers;
        } else {
          followers = List<UserGlobal>.from(
              generalResponseModel!.data.map((element) => UserGlobal.fromJson(element))).toList();
          searchedFollowers = followers;
        }
      }
    } catch (e) {
      log("exception in getting followers listing => ${e.toString()}");
    }
    followers ??= [];
    searchedFollowers ??= [];
    isLoadingData = false;
    update();
  }

  ///upload event's cover pick
  ///
  Future<GeneralResponseModel?> uploadProfileAndBannerImagesRequest(LocalAddEvent localAddEvent,
      {String type = "Event", bool? fromProfile = false}) async {
    Util.showLoading(AppTexts.pleaseWait);
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .uploadProfileOrBannerImagesRepo(
              localAddEvent.id!.toString(), null, localAddEvent.coverPhoto, type);
      if (generalResponseModel?.status?.success == true) {
        Util.showToast(generalResponseModel!.status!.message!);
        AddUpdateRemoveEventBannerImageFunctions()
            .addedImageReflectionOnEventsListingAndDetails(localAddEvent.id!, generalResponseModel);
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
      return null;
    } catch (e) {
      log(e.toString());
      Util.dismiss();
      return null;
    }
  }

  clearAddNewLocalData() {
    eventStartDate.clear();
    eventEndDate.clear();
    startTime.clear();
    endTime.clear();
    localAddEvent.value = LocalAddEvent(id: null, isUpdate: false);
    localAddEvent.value.isUpdate = false;
    addressSearchController.clear();
    update();
  }
}
