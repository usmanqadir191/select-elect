// ignore_for_file: unnecessary_new

import 'package:select_elect/model/global/event_models/event_venue.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/global/user_global.dart';

class GlobalMeetingModel {
  int? id;
  int? userId;
  String? meetingId;
  String? meetingAgenda;
  UserGlobal? user;
  String? date;
  String? startTime;
  String? endTime;
  String? meetingLink;
  String? meetingMinutes;
  String? description;
  int? createdBy;
  int? updatedBy;
  List<MeetingMembers>? meetingMembers;
  List<MeetingMembers>? volunteers;
  List<Medias>? attachments;
  EventVenue? meetingVenue;
  UserGlobal? meetingHost;
  String? createdAt;
  String? updatedAt;

  GlobalMeetingModel(
      {this.id,
      this.userId,
      this.meetingId,
      this.meetingAgenda,
      this.date,
      this.startTime,
      this.endTime,
      this.meetingLink,
      this.meetingMinutes,
      this.description,
      this.createdBy,
      this.updatedBy,
      this.meetingMembers,
      this.createdAt,
      this.updatedAt,
      this.meetingVenue,
      this.volunteers,
      this.attachments,
      this.meetingHost});

  GlobalMeetingModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    meetingId = json['meeting_id'];
    meetingAgenda = json['meeting_agenda'];
    user = json['user'] != null ? UserGlobal.fromJson(json['user']) : null;
    date = json['date'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    meetingLink = json['meeting_link'];
    meetingMinutes = json['meeting_minutes'];
    description = json['description'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    if (json['meeting_members'] != null) {
      meetingMembers = <MeetingMembers>[];
      json['meeting_members'].forEach((v) {
        if (MeetingMembers.fromJson(v).meetingsPivot != null) {
          meetingMembers!.add(MeetingMembers.fromJson(v));
        }
      });
    } else {
      meetingMembers = [];
    }
    if (json['meeting_members'] != null) {
      volunteers = <MeetingMembers>[];
      json['meeting_members'].forEach((v) {
        if (MeetingMembers.fromJson(v).meetingsPivot == null) {
          volunteers!.add(MeetingMembers.fromJson(v));
        }
      });
    }
    if (json['post_media'] != null) {
      attachments = [];
      json['post_media'].forEach((v) {
        attachments?.add(Medias.fromJson(v));
      });
    } else {
      attachments = [];
    }
    meetingVenue =
        json['meeting_venue'] != null ? EventVenue.fromJson(json['meeting_venue']) : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    meetingHost = json['meeting_host'] != null ? UserGlobal.fromJson(json['meeting_host']) : null;
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['meeting_id'] = meetingId;
    data['user'] = user;
    data['meeting_agenda'] = meetingAgenda;
    data['date'] = date;
    data['start_time'] = startTime;
    data['end_time'] = endTime;
    data['meeting_link'] = meetingLink;
    data['meeting_minutes'] = meetingMinutes;
    data['description'] = description;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    if (meetingMembers != null) {
      data['meeting_members'] = meetingMembers!.map((v) => v.toJson()).toList();
    }
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['meeting_venue'] = meetingVenue?.toJson();
    data['meeting_host'] = meetingHost?.toJson();
    return data;
  }
}

class MeetingMembers {
  int? id;
  String? firstName;
  String? lastName;
  String? email;
  String? dob;
  String? address;
  String? about;
  int? partyAffiliationId;
  String? gender;
  String? phoneNumber;
  String? bannerImage;
  String? profileImage;
  int? followingsCount;
  int? followersCount;
  int? likersCount;
  int? likingsCount;
  int? endorsementsCount;
  int? endorsedCount;
  int? volunteersCount;
  bool? isLiked;
  bool? isFollowed;
  bool? isEndorsed;
  int? pageId;
  MeetingsPivot? meetingsPivot;
  String? createdAt;
  String? updatedAt;

  MeetingMembers(
      {this.id,
      this.firstName,
      this.lastName,
      this.email,
      this.dob,
      this.address,
      this.about,
      this.partyAffiliationId,
      this.gender,
      this.phoneNumber,
      this.bannerImage,
      this.profileImage,
      this.followingsCount,
      this.followersCount,
      this.likersCount,
      this.likingsCount,
      this.endorsementsCount,
      this.endorsedCount,
      this.volunteersCount,
      this.isLiked,
      this.isFollowed,
      this.isEndorsed,
      this.pageId,
      this.meetingsPivot,
      this.createdAt,
      this.updatedAt});

  MeetingMembers.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    firstName = json['first_name'];
    lastName = json['last_name'];
    email = json['email'];
    dob = json['dob'];
    address = json['address'];
    about = json['about'];
    partyAffiliationId = json['party_affiliation_id'];
    gender = json['gender'];
    phoneNumber = json['phone_number'];
    bannerImage = json['banner_image'];
    profileImage = json['profile_image'];
    followingsCount = json['followings_count'];
    followersCount = json['followers_count'];
    likersCount = json['likers_count'];
    likingsCount = json['likings_count'];
    endorsementsCount = json['endorsements_count'];
    endorsedCount = json['endorsed_count'];
    volunteersCount = json['volunteers_count'];
    isLiked = json['is_liked'];
    isFollowed = json['is_followed'];
    isEndorsed = json['is_endorsed'];
    pageId = json['page_id'];
    meetingsPivot =
        json['meetings_pivot'] != null ? new MeetingsPivot.fromJson(json['meetings_pivot']) : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['first_name'] = firstName;
    data['last_name'] = lastName;
    data['email'] = email;
    data['dob'] = dob;
    data['address'] = address;
    data['about'] = about;
    data['party_affiliation_id'] = partyAffiliationId;
    data['gender'] = gender;
    data['phone_number'] = phoneNumber;
    data['banner_image'] = bannerImage;
    data['profile_image'] = profileImage;
    data['followings_count'] = followingsCount;
    data['followers_count'] = followersCount;
    data['likers_count'] = likersCount;
    data['likings_count'] = likingsCount;
    data['endorsements_count'] = endorsementsCount;
    data['endorsed_count'] = endorsedCount;
    data['volunteers_count'] = volunteersCount;
    data['is_liked'] = isLiked;
    data['is_followed'] = isFollowed;
    data['is_endorsed'] = isEndorsed;
    data['page_id'] = pageId;
    if (meetingsPivot != null) {
      data['meetings_pivot'] = meetingsPivot!.toJson();
    }
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class MeetingsPivot {
  int? meetingId;
  int? userId;
  String? status;

  MeetingsPivot({this.meetingId, this.userId, this.status});

  MeetingsPivot.fromJson(Map<String, dynamic> json) {
    meetingId = json['meeting_id'];
    userId = json['user_id'];
    status = json['status'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['meeting_id'] = meetingId;
    data['user_id'] = userId;
    data['status'] = status;
    return data;
  }
}
