import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

import 'post_media.dart';

class GlobalTimelineModel {
  GlobalTimelineModel({
    this.id,
    this.description,
    this.userId,
    this.status,
    this.likesCount,
    this.commentsCount,
    this.sharesCount,
    this.postMedia,
    this.isExpanded = false,
    this.currentVisibleMedia = 1,
    this.user,
    this.isLiked = false,
  });

  GlobalTimelineModel.fromJson(dynamic json) {
    id = json['id'];
    description = json['description'];
    userId = json['user_id'];
    userAbleId = int.parse(json['userable_id'].toString());
    userAbleType = json['userable_type'];
    status = json['status'];
    likesCount = json['likes_count'];
    commentsCount = json['comments_count'];
    sharesCount = json['shares_count'];
    isExpanded = false;
    currentVisibleMedia = 1;
    if (json['post_media'] != null) {
      postMedia = [];
      json['post_media'].forEach((v) {
        postMedia?.add(PostMedia.fromJson(v));
      });
    } else if (json['post_medias'] != null) {
      postMedia = [];
      json['post_medias'].forEach((v) {
        postMedia?.add(PostMedia.fromJson(v));
      });
    }
    if (json['userable_type'] == PageTypeEnums.User.name) {
      if (json['userable_object'] != null) {
        user = UserGlobal.fromJson(json['userable_object']);
      } else {
        user = UserGlobal.fromJson(json['userable']);
      }
    }
    if (json['userable_type'] == PageTypeEnums.Page.name) {
      if (json['userable_object'] != null) {
        page = Page.fromJson(json['userable_object']);
      } else {
        page = Page.fromJson(json['userable']);
      }
    }
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isLiked = json['is_liked'] ?? false;
  }

  int? id;
  String? description;
  int? userId;
  int? userAbleId;
  String? userAbleType;
  String? status;
  int? likesCount;
  int? commentsCount;
  int? sharesCount;
  bool? isExpanded;
  int? currentVisibleMedia;
  List<PostMedia>? postMedia;
  UserGlobal? user;
  String? createdAt;
  String? updatedAt;
  Page? page;
  bool? isLiked;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['description'] = description;
    map['user_id'] = userId;
    map['userable_id'] = userAbleId;
    map['userable_type'] = userAbleType;
    map['user_id'] = userId;
    map['status'] = status;
    map['likes_count'] = likesCount;
    map['comments_count'] = commentsCount;
    map['shares_count'] = sharesCount;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;

    if (user != null) {
      map['userable_object'] = user?.toJson();
    } else if (page != null) {
      map['userable_object'] = page?.toJson();
    }
    if (postMedia != null) {
      map['post_media'] = postMedia?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
