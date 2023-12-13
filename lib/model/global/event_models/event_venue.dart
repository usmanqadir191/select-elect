class EventVenue {
  EventVenue({
    this.id,
    this.longitude,
    this.latitude,
    this.address,
    this.postalCode,
    this.stateId,
    this.cityId,
    this.countryId,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
    this.deletedAt,
  });

  EventVenue.fromJson(dynamic json) {
    id = json['id'];
    longitude = json['longitude'];
    latitude = json['latitude'];
    address = json['address'];
    postalCode = json['postal_code'];
    stateId = json['state_id'];
    cityId = json['city_id'];
    countryId = json['country_id'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  int? id;
  dynamic longitude;
  dynamic latitude;
  String? address;
  dynamic postalCode;
  dynamic stateId;
  dynamic cityId;
  dynamic countryId;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;
  dynamic deletedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['longitude'] = longitude;
    map['latitude'] = latitude;
    map['address'] = address;
    map['postal_code'] = postalCode;
    map['state_id'] = stateId;
    map['city_id'] = cityId;
    map['country_id'] = countryId;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    map['deleted_at'] = deletedAt;
    return map;
  }
}
