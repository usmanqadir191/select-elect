import 'package:select_elect/model/global/global_state_model.dart';

class VolunteerWorkExpModel {
  int? id;
  int? userId;
  bool? isUpdate;
  String? startYear;
  String? endYear;
  dynamic stateId;
  GlobalStateModel? state;
  String? volunteerTitle;
  String? organization;
  String? roleDescription;
  int? createdBy;
  int? updatedBy;
  bool? isExpanded;

  VolunteerWorkExpModel(
      {this.id,
      this.userId,
      this.isUpdate,
      this.startYear,
      this.endYear,
      this.stateId,
      this.state,
      this.volunteerTitle,
      this.organization,
      this.roleDescription,
      this.createdBy,
      this.updatedBy,
      this.isExpanded = false});

  VolunteerWorkExpModel.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    startYear = json['start_year'];
    endYear = json['end_year'];
    stateId = json['state_id'];
    volunteerTitle = json['volunteer_title'];
    organization = json['organization_name'];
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
    map['organization_name'] = organization;
    map['role_description'] = roleDescription;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    return map;
  }
}
