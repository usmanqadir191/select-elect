class IssueDescription {
  IssueDescription({
    this.id,
    this.pageId,
    this.positionIssueId,
    this.description,
    this.orderId,
    this.readMore = false,
  });

  IssueDescription.fromJson(dynamic json) {
    id = json['id'];
    pageId = json['page_id'];
    positionIssueId = json['position_issue_id'];
    description = json['description'];
    orderId = json['order_id'];
    readMore = false;
  }

  int? id;
  int? pageId;
  int? positionIssueId;
  String? description;
  int? orderId;
  bool? readMore;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['page_id'] = pageId;
    map['position_issue_id'] = positionIssueId;
    map['description'] = description;
    map['order_id'] = orderId;
    return map;
  }
}
