import 'package:select_elect/model/global/global_state_model.dart';

class EducationModel {
  int? id;
  int? userId;
  bool? isUpdate;
  dynamic startYear;
  dynamic endYear;
  dynamic stateId;
  GlobalStateModel? state;
  String? degreeTitle;
  String? schoolOrInstitute;
  int? createdBy;
  int? updatedBy;

  EducationModel(
      {this.id,
      this.userId,
      this.startYear,
      this.endYear,
      this.stateId,
      this.state,
      this.degreeTitle,
      this.schoolOrInstitute,
      this.createdBy,
      this.updatedBy});

  EducationModel.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    startYear = json['start_year'];
    endYear = json['end_year'];
    stateId = json['state_id'];
    degreeTitle = json['degree_title'];
    schoolOrInstitute = json['school'];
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
    map['degree_title'] = degreeTitle;
    map['school'] = schoolOrInstitute;
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    return map;
  }
}
