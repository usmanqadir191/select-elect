import 'package:select_elect/model/local/issue_description.dart';
import 'package:select_elect/model/local/position_issue_order.dart';

class PositionOnIssueLocal {
  PositionOnIssueLocal({
    this.id,
    this.pageId,
    this.orderId,
    this.isGeneral,
    this.generalIssueId,
    this.title,
    this.isOpened = false,
    this.positionIssueOrder,
    this.description,
  });

  PositionOnIssueLocal.fromJson(dynamic json) {
    id = json['id'];
    isOpened = json['id'] == 1 ? true : false;
    pageId = json['page_id'];
    isGeneral = json['is_general'];
    title = json['title'];
    if (json['position_description'] != null &&
        json['position_description'].runtimeType == List) {
      description = IssueDescription.fromJson(json['position_description']);
    } else if (json['position_issue_description'] != null &&
        json['position_issue_description'].runtimeType == List) {
      if (json['position_issue_description'].isNotEmpty) {
        description =
            IssueDescription.fromJson(json['position_issue_description'][0]);
      }
    }
    if (json['position_issue_order'] != null) {
      positionIssueOrder =
          PositionIssueOrder.fromJson(json['position_issue_order']);
    }
  }

  int? id, pageId, orderId, isGeneral, generalIssueId;
  bool? isOpened;
  String? title;
  PositionIssueOrder? positionIssueOrder;
  IssueDescription? description = IssueDescription();
}
