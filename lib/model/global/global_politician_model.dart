import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/local/add_politician/announce_candidacy_model.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';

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
    this.politicalExperiences,
    this.professionalExperiences,
    this.educations,
    this.volunteerWorks,
    this.candidacyDetails,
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
    if (json['political_details'] != null) {
      politicalExperiences = List<PoliticalExperienceModel>.from(
          json['political_details']
              .map((e) => PoliticalExperienceModel.fromJson(e))).toList();
    }
    if (json['professional_details'] != null) {
      professionalExperiences = List<ProfessionalExperienceModel>.from(
          json['professional_details']
              .map((e) => ProfessionalExperienceModel.fromJson(e))).toList();
    }
    if (json['volunteer_details'] != null) {
      volunteerWorks = List<VolunteerWorkExpModel>.from(
          json['volunteer_details']
              .map((e) => VolunteerWorkExpModel.fromJson(e))).toList();
    }
    if (json['candidate_detail'] != null) {
      candidacyDetails =
          AnnounceCandidacyModel.fromJson(json['candidate_detail']);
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
  List<PoliticalExperienceModel>? politicalExperiences;
  List<ProfessionalExperienceModel>? professionalExperiences;
  List<EducationModel>? educations;
  List<VolunteerWorkExpModel>? volunteerWorks;
  AnnounceCandidacyModel? candidacyDetails;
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
    if (volunteerWorks != null) {
      map['volunteer_details'] =
          volunteerWorks?.map((e) => e.toJson()).toList();
    }
    if (politicalExperiences != null) {
      map['political_details'] =
          politicalExperiences?.map((e) => e.toJson()).toList();
    }
    if (professionalExperiences != null) {
      map['professional_details'] =
          professionalExperiences?.map((e) => e.toJson()).toList();
    }
    map['created_by'] = createdBy;
    map['updated_by'] = updatedBy;
    map['created_at'] = createdAt;
    map['updated_at'] = updatedAt;
    return map;
  }
}
