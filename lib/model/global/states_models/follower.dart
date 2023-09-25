import 'package:select_elect/model/global/user_global.dart';

class Follower {
  Follower({
    this.id,
    this.followableType,
    this.followableId,
    this.followerableType,
    this.followerableId,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.followerable,
  });

  Follower.fromJson(dynamic json) {
    id = json['id'];
    followableType = json['followable_type'];
    followableId = json['followable_id'];
    followerableType = json['followerable_type'];
    followerableId = json['followerable_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    if (json['followerable'] != null) {
      followerable = UserGlobal.fromJson(json['followerable']);
    } else if (json['followable'] != null) {
      followerable = UserGlobal.fromJson(json['followable']);
    } else if (json['likeable'] != null) {
      followerable = UserGlobal.fromJson(json['likeable']);
    } else if (json['likerable'] != null) {
      followerable = UserGlobal.fromJson(json['likerable']);
    }
  }

  int? id;
  String? followableType;
  int? followableId;
  String? followerableType;
  int? followerableId;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  UserGlobal? followerable;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['followable_type'] = followableType;
    map['followable_id'] = followableId;
    map['followerable_type'] = followerableType;
    map['followerable_id'] = followerableId;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['deleted_at'] = deletedAt;
    if (followerable != null) {
      map['followerable'] = followerable?.toJson();
    }
    return map;
  }
}
