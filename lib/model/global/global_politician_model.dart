import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';

class GlobalPoliticianModel {
  GlobalPoliticianModel({
    this.id,
    this.gender,
    this.firstName,
    this.middleName,
    this.lastName,
    this.suffix,
    this.prefix,
    this.dob,
    this.page,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
  });

  GlobalPoliticianModel.fromJson(dynamic json) {
    id = json['id'];
    gender = json['gender'];
    firstName = json['first_name'];
    middleName = json['middle_name'];
    lastName = json['last_name'];
    suffix = json['suffix'];
    prefix = json['prefix'];
    dob = json['dob'];
    page = json['page'] != null ? Page.fromJson(json['page']) : null;
    if (json['educational_details'] != null) {
      educations = List<EducationModel>.from(json['educational_details']
          .map((e) => EducationModel.fromJson(e))).toList();
    }
    if (json['professional_details'] != null) {
      professionalExperiences = List<ProfessionalExperienceModel>.from(
          json['professional_details']
              .map((e) => ProfessionalExperienceModel.fromJson(e))).toList();
    }
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  int? id;
  String? gender;
  String? firstName;
  dynamic middleName;
  String? lastName;
  dynamic suffix;
  dynamic prefix;
  String? dob;
  Page? page;
  List<ProfessionalExperienceModel>? professionalExperiences;
  List<EducationModel>? educations;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['gender'] = gender;
    map['first_name'] = firstName;
    map['middle_name'] = middleName;
    map['last_name'] = lastName;
    map['suffix'] = suffix;
    map['prefix'] = prefix;
    map['dob'] = dob;
    if (page != null) {
      map['page'] = page?.toJson();
    }
    if (educations != null) {
      map['educational_details'] = educations?.map((e) => e.toJson()).toList();
    }
    if (professionalExperiences != null) {
      map['educational_details'] =
          professionalExperiences?.map((e) => e.toJson()).toList();
    }
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}
