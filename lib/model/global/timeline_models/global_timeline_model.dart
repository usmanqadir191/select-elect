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
  });

  GlobalTimelineModel.fromJson(dynamic json) {
    id = json['id'];
    description = json['description'];
    userId = json['user_id'];
    status = json['status'];
    likesCount = json['likes_count'];
    commentsCount = json['comments_count'];
    sharesCount = json['shares_count'];
    if (json['post_media'] != null) {
      postMedia = [];
      json['post_media'].forEach((v) {
        postMedia?.add(PostMedia.fromJson(v));
      });
    }
  }

  int? id;
  String? description;
  int? userId;
  String? status;
  int? likesCount;
  int? commentsCount;
  int? sharesCount;
  List<PostMedia>? postMedia;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['description'] = description;
    map['user_id'] = userId;
    map['status'] = status;
    map['likes_count'] = likesCount;
    map['comments_count'] = commentsCount;
    map['shares_count'] = sharesCount;
    if (postMedia != null) {
      map['post_media'] = postMedia?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
