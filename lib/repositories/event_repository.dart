import 'dart:developer';

import 'package:date_format/date_format.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_event/local_add_event.dart';

class EventRepository extends ApiHelper {
  ///create event Function
  ///
  /// Repo function to create new event
  Future<GeneralResponseModel?> createEventRepo(LocalAddEvent localAddEvent, int userId) async {
    try {
      Map<String, dynamic> body = <String, dynamic>{
        "title": localAddEvent.eventName,
        "user_id": userId,
        "category_id": localAddEvent.category!.id,
        "party_affiliation_id": localAddEvent.partyAffiliation?.id,
        "address": localAddEvent.location,
        "level_id": localAddEvent.politicalLevel?.id,
        "description": localAddEvent.description,
        "start_date":
            formatDate(DateTime.parse(localAddEvent.startDate!), [yyyy, "-", mm, "-", dd]),
        "end_date": formatDate(DateTime.parse(localAddEvent.endDate!), [yyyy, "-", mm, "-", dd]),
        "start_time": "${localAddEvent.startTime?.hour}:${localAddEvent.startTime?.minute}:00",
        "end_time": "${localAddEvent.endTime?.hour}:${localAddEvent.endTime?.minute}:00"
      };
      if (localAddEvent.id != null) {
        body.addAll({"_method": "Put"});
      }
      dynamic resultData = await super.post(
          "createEvent",
          localAddEvent.id != null
              ? Uri.parse("${super.getApiUrls()[updateEvent]!}${localAddEvent.id}")
              : super.getApiUrls()[createEvent]!,
          super.getAuthHeader(),
          body);
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in creating event repo => ${e.toString()}");
      return null;
    }
  }

  ///Get events listing repo
  ///
  ///Repo function to get events listing
  Future<GeneralResponseModel?> getEventsListingRepo(int? id,
      {int page = 1, int isPublic = 1, int isGoing = 0}) async {
    try {
      dynamic resultData = await super.get(
          "get events list",
          Uri.parse("${super.getApiUrls()[getEvents]!}?user_id=$id").replace(
              queryParameters:
                  super.getEventsQueryParams(id, page: page, isPublic: isPublic, isGoing: isGoing)),
          super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get events list repo exception => ${e.toString()}");
      return null;
    }
  }

  ///Get Event detail repo
  ///
  ///Repo function to get event's detail
  Future<GeneralResponseModel?> getEventDetailRepo(String eventId) async {
    try {
      dynamic resultData = await super.get("get event detail",
          Uri.parse("${super.getApiUrls()[showEvent]!}$eventId"), super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get event details repo exception => ${e.toString()}");
      return null;
    }
  }

  ///Send going request for any event
  ///
  ///Repo function to send going request for an event
  Future<GeneralResponseModel?> sendGoingRequestRepo(int eventId, int status) async {
    try {
      dynamic resultData = await super.get(
          "send going request",
          super.getApiUrls()[sendGoingRequest]!.replace(
              queryParameters: {"status": status.toString(), "event_id": eventId.toString()}),
          super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in change event status repo => ${e.toString()}");
      return null;
    }
  }

  ///Delete event function
  ///
  ///Repo function to delete an event
  Future<GeneralResponseModel?> deleteEventRepo(String eventId) async {
    try {
      dynamic resultData = await super.delete("remove event",
          Uri.parse("${super.getApiUrls()[deleteEvent]!}/$eventId"), super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("delete event repo exception => ${e.toString()}");
      return null;
    }
  }

  ///Add members to event
  ///
  ///Repo function to add members to an event
  Future<GeneralResponseModel?> addMembersToEvent(int eventId, List<int> members) async {
    try {
      dynamic resultData = await super.post(
          "add members to event",
          super.getApiUrls()[addEventMembers]!,
          super.getAuthHeader(),
          {"event_id": eventId, "event_members": members});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in add members to event repo => ${e.toString()}");
      return null;
    }
  }
}
