class GlobalCityModel {
  int? id;
  String? name;
  int? stateId;
  int? countyId;
  int? createdBy;
  int? updatedBy;
  String? deletedAt;
  String? createdAt;
  String? updatedAt;

  GlobalCityModel(
      {this.id,
      this.name,
      this.stateId,
      this.countyId,
      this.createdBy,
      this.updatedBy,
      this.deletedAt,
      this.createdAt,
      this.updatedAt});

  GlobalCityModel.fromJson(Map<dynamic, dynamic> json) {
    id = json['id'];
    name = json['name'];
    stateId = json['state_id'];
    countyId = json['county_id'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    deletedAt = json['deleted_at'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['name'] = name;
    data['state_id'] = stateId;
    data['county_id'] = countyId;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['deleted_at'] = deletedAt;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
