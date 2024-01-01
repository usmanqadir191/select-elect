import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/local/issue_description.dart';
import 'package:select_elect/model/local/position_issue_order.dart';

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
    this.positionIssueOrder,
    this.issueDescription,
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
    peopleCount = json['users_count'] ?? 0;
    if (json['position_description'] != null &&
        json['position_description'].runtimeType == List) {
      issueDescription =
          IssueDescription.fromJson(json['position_description']);
    } else if (json['position_issue_description'] != null &&
        json['position_issue_description'].runtimeType == List) {
      if (json['position_issue_description'].isNotEmpty) {
        issueDescription =
            IssueDescription.fromJson(json['position_issue_description'][0]);
      }
    }
    if (json['position_issue_order'] != null) {
      positionIssueOrder =
          PositionIssueOrder.fromJson(json['position_issue_order']);
    }
  }

  num? id;
  String? title;
  String? type;
  num? isGeneral;
  num? pageId;
  Page? page;
  num? createdBy;
  num? updatedBy;
  int? peopleCount;
  PositionIssueOrder? positionIssueOrder;
  IssueDescription? issueDescription;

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
    map['users_count'] = peopleCount;
    return map;
  }
}
