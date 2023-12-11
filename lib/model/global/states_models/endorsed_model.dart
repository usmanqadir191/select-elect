import 'package:select_elect/model/global/page.dart';

class EndorsedModel {
  EndorsedModel({
    this.id,
    this.endorsedableType,
    this.endorsedableId,
    this.endorsementableType,
    this.endorsementableId,
    this.endorsementComment,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
    this.endorsedable,
  });

  EndorsedModel.fromJson(dynamic json) {
    id = json['id'];
    endorsedableType = json['endorsedable_type'];
    endorsedableId = json['endorsedable_id'];
    endorsementableType = json['endorsementable_type'];
    endorsementableId = json['endorsementable_id'];
    endorsementComment = json['endorsement_comment'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
    endorsedable = json['endorsedable'] != null
        ? Page.fromJson(json['endorsedable'])
        : null;
  }

  int? id;
  String? endorsedableType;
  int? endorsedableId;
  String? endorsementableType;
  int? endorsementableId;
  String? endorsementComment;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;
  Page? endorsedable;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['endorsedable_type'] = endorsedableType;
    map['endorsedable_id'] = endorsedableId;
    map['endorsementable_type'] = endorsementableType;
    map['endorsementable_id'] = endorsementableId;
    map['endorsement_comment'] = endorsementComment;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['deleted_at'] = deletedAt;
    if (endorsedable != null) {
      map['endorsedable'] = endorsedable?.toJson();
    }
    return map;
  }
}
