class GlobalReportTypeModel {
  GlobalReportTypeModel({
    this.id,
    this.title,
    this.slug,
    this.type,
    this.isGeneral,
    this.pageId,
    this.createdBy,
    this.updatedBy,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  GlobalReportTypeModel.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    slug = json['slug'];
    type = json['type'];
    isGeneral = json['is_general'];
    pageId = json['page_id'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  int? id;
  String? title;
  String? slug;
  String? type;
  int? isGeneral;
  dynamic pageId;
  int? createdBy;
  int? updatedBy;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['slug'] = slug;
    map['type'] = type;
    map['is_general'] = isGeneral;
    map['page_id'] = pageId;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['deleted_at'] = deletedAt;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}
