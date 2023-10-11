class PostMedia {
  PostMedia({
    this.id,
    this.postId,
    this.mediaType,
    this.mediaPath,
  });

  PostMedia.fromJson(dynamic json) {
    id = json['id'];
    postId = json['post_id'];
    mediaType = json['media_type'];
    mediaPath = json['media_path'];
  }

  int? id;
  int? postId;
  String? mediaType;
  String? mediaPath;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['post_id'] = postId;
    map['media_type'] = mediaType;
    map['media_path'] = mediaPath;
    return map;
  }
}
