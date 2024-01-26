import 'package:select_elect/model/global/global_state_model.dart';

class ProfessionalExperienceModel {
  int? id;
  int? userId;
  bool? isUpdate;
  dynamic startYear;
  dynamic endYear;
  dynamic stateId;
  GlobalStateModel? state;
  String? jobTitle;
  String? company;
  String? roleDescription;
  int? createdBy;
  int? updatedBy;
  bool? isExpanded;

  ProfessionalExperienceModel(
      {this.id,
      this.userId,
      this.isUpdate,
      this.startYear,
      this.endYear,
      this.stateId,
      this.state,
      this.jobTitle,
      this.company,
      this.roleDescription,
      this.createdBy,
      this.updatedBy,
      this.isExpanded = false});

  ProfessionalExperienceModel.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    startYear = json['start_year'];
    endYear = json['end_year'];
    stateId = json['state_id'];
    jobTitle = json['job_title'];
    company = json['company_name'];
    roleDescription = json['role_description'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    isExpanded = false;
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['start_year'] = startYear;
    map['end_year'] = endYear;
    map['state_id'] = stateId;
    map['job_title'] = jobTitle;
    map['company_name'] = company;
    map['role_description'] = roleDescription;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['updated_by'] = updatedBy;
    return map;
  }
}
