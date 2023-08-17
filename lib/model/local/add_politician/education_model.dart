class EducationModel {
  int? id;
  int? userId;
  dynamic startYear;
  dynamic endYear;
  String? state;
  String? degreeTitle;
  String? schoolOrInstitute;
  int? createdBy;
  int? updatedBy;

  EducationModel(
      {this.id,
      this.userId,
      this.startYear,
      this.endYear,
      this.state,
      this.degreeTitle,
      this.schoolOrInstitute,
      this.createdBy,
      this.updatedBy});

  EducationModel.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    startYear = json['start_date'];
    endYear = json['end_date'];
    degreeTitle = json['degree_title'];
    schoolOrInstitute = json['school'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['start_date'] = startYear;
    map['end_date'] = endYear;
    map['degree_title'] = degreeTitle;
    map['school'] = schoolOrInstitute;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    return map;
  }
}
