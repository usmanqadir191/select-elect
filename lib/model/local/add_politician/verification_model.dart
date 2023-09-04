class VerificationModel {
  int? id;
  int? pageId;
  String? documentType;
  String? documentValue;
  String? comment;
  int? status;
  dynamic verifiedBy;

  VerificationModel(
      {this.id, this.pageId, this.documentType, this.documentValue});

  VerificationModel.fromJson(dynamic json) {
    id = json['id'];
    pageId = json['page_id'];
    documentType = json['document_type'];
    documentValue = json['document_value'];
    comment = json['comment'];
    status = json['status'];
    verifiedBy = json['verified_by'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['page_id'] = pageId;
    map['document_type'] = documentType;
    map['document_value'] = documentValue;
    map['comment'] = comment;
    map['status'] = status;
    map['verified_by'] = verifiedBy;
    return map;
  }
}
