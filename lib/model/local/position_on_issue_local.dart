class PositionOnIssueLocal {
  PositionOnIssueLocal({
    this.id,
    this.pageId,
    this.orderId,
    this.isGeneral,
    this.title,
    this.isOpened = false,
    this.description,
  });

  PositionOnIssueLocal.fromJson(dynamic json) {
    id = json['id'];
    isOpened = json['id'] == 1 ? true : false;
    pageId = json['page_id'];
    isGeneral = json['is_general'];
    title = json['title'];
    description = json['description'];
  }

  int? id, pageId, orderId, isGeneral;
  bool? isOpened;
  String? title;
  String? description;
}
