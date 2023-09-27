import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

class Following {
  Following({
    this.id,
    this.followableType,
    this.followableId,
    this.followerableType,
    this.followerableId,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.followableUser,
    this.followablePage,
  });

  Following.fromJson(dynamic json) {
    id = json['id'];
    followableType = json['followable_type'];
    followableId = json['followable_id'];
    followerableType = json['followerable_type'];
    followerableId = json['followerable_id'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    if (json['followable_type'] == PageTypeEnums.User.name) {
      if (json['followable'] != null) {
        followableUser = UserGlobal.fromJson(json['followable']);
      }
    } else {
      if (json['followable'] != null) {
        followablePage = Page.fromJson(json['followable']);
      }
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
  UserGlobal? followableUser;
  Page? followablePage;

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
    map['followerable'] = followableUser?.toJson() ?? followablePage?.toJson();

    return map;
  }
}
