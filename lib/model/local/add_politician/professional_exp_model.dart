class ProfessionalExperienceModel {
  int? id;
  int? userId;
  dynamic startYear;
  dynamic endYear;
  String? state;
  String? jobTitle;
  String? company;
  String? roleDescription;
  int? createdBy;
  int? updatedBy;

  ProfessionalExperienceModel(
      {this.id,
      this.userId,
      this.startYear,
      this.endYear,
      this.state,
      this.jobTitle,
      this.company,
      this.roleDescription,
      this.createdBy,
      this.updatedBy});

  ProfessionalExperienceModel.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    startYear = json['start_date'];
    endYear = json['end_date'];
    jobTitle = json['job_title'];
    company = json['company_name'];
    roleDescription = json['role_description'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['start_date'] = startYear;
    map['end_date'] = endYear;
    map['job_title'] = jobTitle;
    map['company_name'] = company;
    map['role_description'] = roleDescription;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    return map;
  }
}
