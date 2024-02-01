import 'package:select_elect/model/global/global_category_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

import 'event_party_detail.dart';
import 'event_venue.dart';

class GlobalEventModel {
  GlobalEventModel({
    this.id,
    this.title,
    this.userId,
    this.user,
    this.categoryId,
    this.category,
    this.partyAffiliationId,
    this.partyDetail,
    this.levelId,
    this.level,
    this.description,
    this.venueId,
    this.eventVenue,
    this.startDate,
    this.endDate,
    this.startTime,
    this.endTime,
    this.isGoing,
    this.page,
    this.isExpanded = false,
    this.eventHost,
    this.totalGoing,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
  });

  GlobalEventModel.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    userId = json['user_id'];
    user = json['user'] != null ? UserGlobal.fromJson(json['user']) : null;
    categoryId = json['category_id'];
    category = json['category'] != null ? GlobalCategoryModel.fromJson(json['category']) : null;
    partyAffiliationId = json['party_affiliation_id'];
    partyDetail = json['party_detail'] != null ? PartyDetail.fromJson(json['party_detail']) : null;
    levelId = json['level_id'];
    level = json['level'] != null ? GlobalPartyLevelModel.fromJson(json['level']) : null;
    description = json['description'];
    venueId = json['venue_id'];
    eventVenue = json['event_venue'] != null ? EventVenue.fromJson(json['event_venue']) : null;
    startDate = json['start_date'];
    endDate = json['end_date'];
    startTime = json['start_time'];
    endTime = json['end_time'];
    isGoing = json['is_going'] != null && json['is_going'].runtimeType == int
        ? json['is_going'] == 1
            ? true
            : false
        : json['is_going'] ?? false;
    page = json['page'] != null ? Page.fromJson(json['page']) : null;
    eventHost = json['host'] != null ? UserGlobal.fromJson(json['host']) : null;
    if (json['event_members'] != null) {
      eventMembers =
          List<UserGlobal>.from(json['event_members'].map((e) => UserGlobal.fromJson(e))).toList();
    }
    totalGoing = json['total_going'] ?? 0;
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  int? id;
  String? title;
  int? userId;
  UserGlobal? user;
  int? categoryId;
  GlobalCategoryModel? category;
  int? partyAffiliationId;
  PartyDetail? partyDetail;
  int? levelId;
  GlobalPartyLevelModel? level;
  String? description;
  int? venueId;
  EventVenue? eventVenue;
  String? startDate;
  String? endDate;
  String? startTime;
  String? endTime;
  Page? page;
  bool? isGoing;
  bool? isExpanded;
  UserGlobal? eventHost;
  int? createdBy;
  int? updatedBy;
  int? totalGoing;
  String? createdAt;
  String? updatedAt;
  List<UserGlobal>? eventMembers;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['user_id'] = userId;
    if (user != null) {
      map['user'] = user?.toJson();
    }
    map['category_id'] = categoryId;
    if (category != null) {
      map['category'] = category?.toJson();
    }
    map['party_affiliation_id'] = partyAffiliationId;
    if (partyDetail != null) {
      map['party_detail'] = partyDetail?.toJson();
    }
    map['level_id'] = levelId;
    if (level != null) {
      map['level'] = level?.toJson();
    }
    map['description'] = description;
    map['venue_id'] = venueId;
    if (eventVenue != null) {
      map['event_venue'] = eventVenue?.toJson();
    }
    map['start_date'] = startDate;
    map['end_date'] = endDate;
    map['start_time'] = startTime;
    map['end_time'] = endTime;
    map['is_going'] = isGoing;
    if (page != null) {
      map['page'] = page?.toJson();
    }
    if (eventHost != null) {
      map['event_host'] = eventHost?.toJson();
    }
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}
