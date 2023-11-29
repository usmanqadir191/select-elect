import 'package:select_elect/model/local/local_post_media.dart';

class LocalMeetingModel {
  String? meetingAgenda;
  String? date;
  String? startTime;
  String? endTime;
  String? type;
  String? venue;
  String? meetingLink;
  String? description;
  List<LocalPostMediaModel>? productMedia;
  List<String>? invitationList;
  LocalMeetingModel({
    this.meetingAgenda,
    this.date,
    this.startTime,
    this.endTime,
    this.type,
    this.venue,
    this.meetingLink,
    this.description,
    this.productMedia,
    this.invitationList,
  });
}
