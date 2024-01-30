import 'package:flutter/material.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/local/local_post_media.dart';

class LocalMeetingModel {
  int? id;
  String? meetingAgenda;
  String? date;
  String? startTime;
  String? endTime;
  String? type;
  String? venue;
  String? latitude;
  String? longitude;
  String? meetingLink;
  String? description;
  List<LocalPostMediaModel>? meetingMedia;
  List<Medias>? previousMedia;
  List<int>? deletedMedia;
  List<String>? invitationList;
  TextEditingController? venueController;

  LocalMeetingModel({
    this.id,
    this.meetingAgenda,
    this.date,
    this.startTime,
    this.endTime,
    this.latitude,
    this.longitude,
    this.type = "Physical",
    this.venue,
    this.meetingLink,
    this.previousMedia,
    this.deletedMedia,
    this.description,
    this.meetingMedia,
    this.invitationList,
    this.venueController,
  });
}
