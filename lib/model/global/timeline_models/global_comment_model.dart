import 'package:select_elect/model/global/user_global.dart';

class GlobalCommentModel {
  GlobalCommentModel({
    this.id,
    this.postId,
    this.commentText,
    this.commentImage,
    this.parentId,
    this.likesCount,
    this.createdBy,
    this.updatedBy,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
    this.replies,
    this.status,
    this.userId,
    this.user,
    this.isLiked = 0,
  });

  GlobalCommentModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    postId = json['post_id'];
    commentText = json['comment_text'];
    commentImage = json['comment_image'];
    parentId = json['parent_id'];
    likesCount = json['likes_count'];
    userId = json["user_id"].runtimeType == int
        ? json["user_id"]
        : int.parse(json["user_id"].toString());
    isLiked = json['is_liked'] ?? 0;
    status = json['status'] ?? 1;
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    if (json['children'] != null && json['children'].isNotEmpty) {
      replies = List<GlobalCommentModel>.from(json['children']!
          .map((reply) => GlobalCommentModel.fromJson(reply))).toList();
    }
    if (json['user'] != null) {
      user = UserGlobal.fromJson(json['user']);
    }
  }

  int? id;
  int? postId;
  String? commentText;
  dynamic commentImage;
  int? parentId;
  dynamic likesCount;
  int? createdBy;
  int? updatedBy;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;
  int? isLiked;
  int? userId;
  int? status;
  UserGlobal? user;
  List<GlobalCommentModel>? replies;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['post_id'] = postId;
    map['user_id'] = userId;
    map['comment_text'] = commentText;
    map['comment_image'] = commentImage;
    map['parent_id'] = parentId;
    map['likes_count'] = likesCount;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['deleted_at'] = deletedAt;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['status'] = status;
    map['is_liked'] = isLiked;
    map['user'] = user?.toJson();
    return map;
  }
}
