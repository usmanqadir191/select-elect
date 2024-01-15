import 'package:select_elect/model/global/user_global.dart';

import 'volunteer_work_types.dart';

class GlobalVolunteers {
  UserGlobal? userGlobal;
  GlobalVolunteerModel? globalVolunteerModel;

  GlobalVolunteers({
    this.userGlobal,
    this.globalVolunteerModel,
  });

  GlobalVolunteers.fromJson(dynamic json) {
    userGlobal = UserGlobal.fromJson(json);
    if (json['volunteers'] != null && (json['volunteers'].isNotEmpty ?? false)) {
      globalVolunteerModel = GlobalVolunteerModel.fromJson(json['volunteers'][0]);
    }
  }
}

class GlobalVolunteerModel {
  GlobalVolunteerModel({
    this.id,
    this.userId,
    this.pageId,
    this.status,
    this.message,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.userGlobal,
    this.volunteerWorkTypes,
  });

  GlobalVolunteerModel.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    pageId = json['page_id'];
    status = json['status'];
    message = json['message'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    userGlobal = json['user'] != null ? UserGlobal.fromJson(json['user']) : null;
    if (json['volunteer_work_types'] != null) {
      volunteerWorkTypes = [];
      json['volunteer_work_types'].forEach((v) {
        volunteerWorkTypes?.add(VolunteerWorkTypes.fromJson(v));
      });
    }
  }

  int? id;
  int? userId;
  int? pageId;
  String? status;
  String? message;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  UserGlobal? userGlobal;
  List<VolunteerWorkTypes>? volunteerWorkTypes;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['page_id'] = pageId;
    map['status'] = status;
    map['message'] = message;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['deleted_at'] = deletedAt;
    map['user'] = userGlobal;
    if (volunteerWorkTypes != null) {
      map['volunteer_work_types'] = volunteerWorkTypes?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
