class GlobalPosition {
  GlobalPosition({
    this.id,
    this.positionName,
    this.status,
    this.createdBy,
    this.updatedBy,
  });

  GlobalPosition.fromJson(dynamic json) {
    id = json['id'];
    positionName = json['position_name'];
    status = json['status'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
  }
  int? id;
  String? positionName;
  dynamic status;
  int? createdBy;
  int? updatedBy;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['position_name'] = positionName;
    map['status'] = status;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    return map;
  }
}
