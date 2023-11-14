// class PostMedia {
//   PostMedia({
//     this.id,
//     this.postId,
//     this.mediaType,
//     this.mediaPath,
//   });
//
//   PostMedia.fromJson(dynamic json) {
//     id = json['id'];
//     postId = json['post_id'];
//     mediaType = json['media_type'];
//     mediaPath = json['media_path'];
//   }
//
//   int? id;
//   int? postId;
//   String? mediaType;
//   String? mediaPath;
//
//   Map<String, dynamic> toJson() {
//     final map = <String, dynamic>{};
//     map['id'] = id;
//     map['post_id'] = postId;
//     map['media_type'] = mediaType;
//     map['media_path'] = mediaPath;
//     return map;
//   }
// }

class Medias {
  int? id;
  String? mediaableType;
  int? mediaableId;
  String? mediaType;
  String? mediaPath;

  Medias({this.id, this.mediaableType, this.mediaableId, this.mediaType, this.mediaPath});

  Medias.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    mediaableType = json['mediaable_type'];
    mediaableId = json['mediaable_id'];
    mediaType = json['media_type'];
    mediaPath = json['media_path'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['mediaable_type'] = mediaableType;
    data['mediaable_id'] = mediaableId;
    data['media_type'] = mediaType;
    data['media_path'] = mediaPath;
    return data;
  }
}
