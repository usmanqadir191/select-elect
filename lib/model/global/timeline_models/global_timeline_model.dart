import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/timeline_models/global_poll.dart';
import 'package:select_elect/model/global/user_global.dart';

import 'post_media.dart';

class GlobalTimelineModel {
  GlobalTimelineModel({
    this.id,
    this.description,
    this.userId,
    this.status = "public",
    this.likesCount,
    this.commentsCount,
    this.sharesCount,
    this.postMedia,
    this.commentStatus = 1,
    this.isExpanded = false,
    this.currentVisibleMedia = 1,
    this.user,
    this.createdBy,
    this.isLiked = false,
    this.issueId,
    this.parentPost,
    this.allowMultiSelect,
    this.createdAt,
    this.expirationDate,
    this.expirationTime,
    this.pollModel,
    this.updatedAt,
    this.userAbleId,
    this.userAbleType,
    this.votesCount = 0,
  });

  GlobalTimelineModel.fromJson(dynamic json) {
    id = json['id'];
    description = json['description'];
    userId = json['user_id'].runtimeType == String ? int.parse(json['user_id']) : json['user_id'];
    status = json['status'] ?? PostPrivacyEnum.public.name;
    likesCount = json['likes_count'] ?? 0;
    commentsCount = json['comments_count'] ?? 0;
    sharesCount = json['shares_count'] ?? 0;
    isExpanded = false;
    commentStatus = json['comments_status'] ?? 1;
    expirationDate = json['expiration_date'];
    expirationTime = json['expiration_time'];
    votesCount = json['votes_count'] ?? 0;
    allowMultiSelect = json['allow_multiselect'] ?? 0;
    currentVisibleMedia = 1;
    if (json['post_media'] != null) {
      postMedia = [];
      json['post_media'].forEach((v) {
        postMedia?.add(Medias.fromJson(v));
      });
    } else if (json['post_medias'] != null) {
      postMedia = [];
      json['post_medias'].forEach((v) {
        postMedia?.add(Medias.fromJson(v));
      });
    } else {
      json['post_media'] = null;
    }
    user = json['user'] != null ? UserGlobal.fromJson(json['user']) : null;
    createdBy = json['created_by'] != null ? UserGlobal.fromJson(json['created_by']) : null;
    pollModel =
        json['pole_question'] != null ? GlobalPollModel.fromJson(json['pole_question']) : null;
    parentPost =
        json['parent_post'] != null ? GlobalTimelineModel.fromJson(json['parent_post']) : null;
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    isLiked = json['is_liked'] ?? false;
    issueId = json['issue_id'] != null && json['issue_id'] != 0 ? json['issue_id'] : null;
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
  int? commentStatus;
  List<Medias>? postMedia;
  String? expirationDate;
  String? expirationTime;
  int? votesCount;
  int? allowMultiSelect;
  GlobalPollModel? pollModel;
  GlobalTimelineModel? parentPost;
  TimelineTypeEnums? timelineTypeEnums;
  UserGlobal? user;
  UserGlobal? createdBy;
  String? createdAt;
  String? updatedAt;
  bool? isLiked;
  int? issueId;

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
    map['is_liked'] = isLiked;
    map['comments_count'] = commentsCount;
    map['comment_status'] = commentStatus;
    map['shares_count'] = sharesCount;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['comment_status'] = commentStatus;
    map['expiration_date'] = expirationDate;
    map['expiration_time'] = expirationTime;
    map['votes_count'] = votesCount;
    map['allow_multiselect'] = allowMultiSelect;
    map['issue_id'] = issueId;

    if (user != null) {
      map['user'] = user?.toJson();
    }
    if (postMedia != null) {
      map['post_media'] = postMedia?.map((v) => v.toJson()).toList();
      map['post_medias'] = postMedia?.map((v) => v.toJson()).toList();
    }
    if (pollModel != null) {
      map['pole_question'] = pollModel?.toJson();
    }
    if (createdBy != null) {
      map['created_by'] = createdBy?.toJson();
    }
    if (parentPost != null) {
      map['[parent_post]'] = parentPost?.toJson();
    }
    return map;
  }
}
