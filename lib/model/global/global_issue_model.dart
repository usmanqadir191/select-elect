import 'package:select_elect/model/global/page.dart';

class GlobalIssueModel {
  GlobalIssueModel({
    this.id,
    this.title,
    this.type,
    this.isGeneral,
    this.pageId,
    this.page,
    this.createdBy,
    this.updatedBy,
  });

  GlobalIssueModel.fromJson(dynamic json) {
    id = json['id'];
    title = json['title'];
    type = json['type'];
    isGeneral = json['is_general'];
    pageId = json['page_id'];
    page = json['page'] != null ? Page.fromJson(json['page']) : null;
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
  }

  num? id;
  String? title;
  String? type;
  num? isGeneral;
  num? pageId;
  Page? page;
  num? createdBy;
  num? updatedBy;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['title'] = title;
    map['type'] = type;
    map['is_general'] = isGeneral;
    map['page_id'] = pageId;
    if (page != null) {
      map['page'] = page?.toJson();
    }
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    return map;
  }
}
