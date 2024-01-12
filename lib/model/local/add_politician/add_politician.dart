import 'dart:io';

import 'package:flutter/cupertino.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/model/local/add_politician/official_info_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/add_politician/politician_name_model.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/model/local/add_politician/verification_model.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';

class AddPoliticianMD {
  int? id;
  PoliticianNameMD? politicianNames;
  OfficialInfoModel? officialInfo;
  List<PoliticalExperienceModel>? politicalExperiences;
  List<ProfessionalExperienceModel>? professionalExperiences;
  List<EducationModel>? educations;
  List<VolunteerWorkExpModel>? volunteerWorks;
  VerificationModel? verificationModel;
  bool? is18YearsOld;
  bool? isAmericanCitizen;
  File? coverPhoto;
  File? profilePhoto;
  bool? isAddingPoliticalExperience;
  bool? isAddingProfessionalExp;
  bool? isAddingVolunteerExp;
  bool? isAddingEducation;

  AddPoliticianMD(
      {this.id,
      this.politicianNames,
      this.officialInfo,
      this.politicalExperiences,
      this.professionalExperiences,
      this.educations,
      this.volunteerWorks,
      this.isAddingPoliticalExperience,
      this.isAddingProfessionalExp,
      this.isAddingVolunteerExp,
      this.isAddingEducation,
      this.verificationModel,
      this.profilePhoto,
      this.coverPhoto,
      this.is18YearsOld = false,
      this.isAmericanCitizen = false});
}
