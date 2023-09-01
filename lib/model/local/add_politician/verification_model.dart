class VerificationModel {
  int? id;
  int? pageId;
  String? documentType;
  String? documentValue;

  VerificationModel(
      {this.id, this.pageId, this.documentType, this.documentValue});

  VerificationModel.fromJson(dynamic json) {
    id = json['id'];
    pageId = json['page_id'];
    documentType = json['document_type'];
    documentValue = json['document_value'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page_id'] = pageId;
    map['document_type'] = documentType;
    map['document_value'] = documentValue;
    return map;
  }
}
