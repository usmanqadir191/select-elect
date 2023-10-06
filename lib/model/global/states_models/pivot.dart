class Pivot {
  Pivot({
    this.volunteerId,
    this.volunteerWorkTypeId,
  });

  Pivot.fromJson(dynamic json) {
    volunteerId = json['volunteer_id'];
    volunteerWorkTypeId = json['volunteer_work_type_id'];
  }
  int? volunteerId;
  int? volunteerWorkTypeId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['volunteer_id'] = volunteerId;
    map['volunteer_work_type_id'] = volunteerWorkTypeId;
    return map;
  }
}
