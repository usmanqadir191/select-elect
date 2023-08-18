class VolunteerWorkExpModel {
  int? id;
  int? userId;
  int? startYear;
  int? endYear;
  dynamic stateId;
  String? state;
  String? volunteerTitle;
  String? partyOrCandidate;
  String? roleDescription;
  int? createdBy;
  int? updatedBy;

  VolunteerWorkExpModel(
      {this.id,
      this.userId,
      this.startYear,
      this.endYear,
      this.stateId,
      this.state,
      this.volunteerTitle,
      this.partyOrCandidate,
      this.roleDescription,
      this.createdBy,
      this.updatedBy});

  VolunteerWorkExpModel.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    startYear = json['start_year'];
    endYear = json['end_year'];
    stateId = json['state_id'];
    volunteerTitle = json['volunteer_title'];
    partyOrCandidate = json['organization_name'];
    roleDescription = json['role_description'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['start_year'] = startYear;
    map['end_year'] = endYear;
    map['state_id'] = stateId;
    map['volunteer_title'] = volunteerTitle;
    map['organization_name'] = partyOrCandidate;
    map['role_description'] = roleDescription;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    return map;
  }
}
