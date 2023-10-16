class PositionIssueOrder {
  PositionIssueOrder({
    this.id,
    this.positionIssueId,
    this.pageId,
    this.orderId,
    this.createdBy,
    this.updatedBy,
    this.deletedAt,
    this.createdAt,
    this.updatedAt,
  });

  PositionIssueOrder.fromJson(dynamic json) {
    id = json['id'];
    positionIssueId = json['position_issue_id'];
    pageId = json['page_id'];
    orderId = json['order_id'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  int? id;
  int? positionIssueId;
  int? pageId;
  int? orderId;
  int? createdBy;
  int? updatedBy;
  dynamic deletedAt;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['position_issue_id'] = positionIssueId;
    map['page_id'] = pageId;
    map['order_id'] = orderId;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['deleted_at'] = deletedAt;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}
