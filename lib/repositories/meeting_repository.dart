import 'dart:developer';
import 'dart:io';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/local_meeting_model.dart';
import 'package:select_elect/repositories/common_repository.dart';

class MeetingRepository extends ApiHelper {
  ///create meeting
  Future<GeneralResponseModel?> createMeetingRepo(
      LocalMeetingModel localMeetingModel, String userId) async {
    try {
      final fields = <String, String>{
        "user_id": userId,
        "meeting_agenda": localMeetingModel.meetingAgenda ?? "",
        "date": localMeetingModel.date ?? "",
        "start_time": localMeetingModel.startTime!.split(":").length > 2
            ? localMeetingModel.startTime!
            : "${localMeetingModel.startTime}:00",
        "end_time": localMeetingModel.endTime!.split(":").length > 2
            ? localMeetingModel.endTime!
            : "${localMeetingModel.endTime}:00",
        "description": localMeetingModel.description ?? "",
      };
      if (localMeetingModel.id != null) {
        fields.addAll({"_method": "Put"});
      }
      fields.addAll(
        {"address": localMeetingModel.venue ?? ""},
      );
      if (localMeetingModel.venue != null) {
        fields.addAll(
          {"latitude": localMeetingModel.latitude ?? "52.776"},
        );
        fields.addAll(
          {"longitude": localMeetingModel.longitude ?? "21.5148"},
        );
      }
      if (localMeetingModel.meetingLink != null) {
        fields.addAll(
          {"meeting_link": localMeetingModel.meetingLink ?? ""},
        );
      }
      List<File> files = [];
      for (int i = 0; i < (localMeetingModel.meetingMedia?.length ?? 0); i++) {
        fields
            .addAll({"media[$i][media_type]": localMeetingModel.meetingMedia![i].mediaType!.name});
        files.add(localMeetingModel.meetingMedia![i].mediaFile!);
      }
      for (int i = 0; i < (localMeetingModel.invitationList?.toSet().toList().length ?? 0); i++) {
        fields.addAll({"meeting_members[$i]": localMeetingModel.invitationList![i]});
      }

      var data = await CommonRepository().createPostMultiPartRequest(
          localMeetingModel.id != null
              ? Uri.parse("${super.getApiUrls()[updateMeeting]!}${localMeetingModel.id}")
              : super.getApiUrls()[addMeeting]!,
          super.getAuthHeader(),
          files,
          fields);
      return GeneralResponseModel.fromJson(data);
    } catch (e) {
      log("exception in create meeting request => ${e.toString()}");
      return null;
    }
  }

  ///Get Meeting repo
  Future<GeneralResponseModel?> getMeetingListRepo(
      {Map<String, dynamic>? queryParams = ApiHelper.jobQueryParams}) async {
    try {
      dynamic resultData = await super.get(
          "get meetings list",
          super.getApiUrls()[getMeetings]!.replace(queryParameters: queryParams),
          super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get meeting list repo exception => ${e.toString()}");
      return null;
    }
  }

  ///Get Meeting detail repo
  Future<GeneralResponseModel?> getMeetingDetailRepo(String meetingId) async {
    try {
      dynamic resultData = await super.get("get meeting detail",
          Uri.parse("${super.getApiUrls()[showMeeting]!}$meetingId"), super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get meeting details repo exception => ${e.toString()}");
      return null;
    }
  }

  ///remove Meeting repo
  Future<GeneralResponseModel?> removeMeetingListRepo(String id) async {
    try {
      dynamic resultData = await super.delete("remove meetings",
          Uri.parse("${super.getApiUrls()[removeMeetings]!}/$id"), super.getAuthHeader());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("delete meeting repo exception => ${e.toString()}");
      return null;
    }
  }

  ///repo function to send meeting minutes to all invitees
  Future<GeneralResponseModel?> sendMeetingMinutesRepo(
      String meetingId, String minutesOfMeeting) async {
    try {
      dynamic resultData = await super.post(
          "send meeting minutes",
          super.getApiUrls()[sendMeetingMinutes]!,
          super.getAuthHeader(),
          {"meeting_id": int.parse(meetingId), "meeting_minutes": minutesOfMeeting});
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in send meeting minutes repo => ${e.toString()}");
      return null;
    }
  }
}
