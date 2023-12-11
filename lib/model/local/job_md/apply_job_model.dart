import 'dart:io';

class ApplyJobModel {
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  String? state;
  String? city;
  File? cv;
  List<JobEducationMD>? educationList;
  List<JobExperienceMd>? experienceList;

  ApplyJobModel(
      {this.firstName,
      this.lastName,
      this.email,
      this.phoneNumber,
      this.state,
      this.city,
      this.cv,
      this.educationList,
      this.experienceList});
}

class JobEducationMD {
  String? startYear;
  String? endYear;
  bool? iStillStudy;
  String? degreeName;
  String? instituteName;
  JobEducationMD(
      {this.startYear,
      this.endYear,
      this.iStillStudy = false,
      this.degreeName,
      this.instituteName});
}

class JobExperienceMd {
  String? startYear;
  bool? iStillWork;
  String? designation;
  String? organizationName;
  JobExperienceMd(
      {this.startYear, this.iStillWork = false, this.designation, this.organizationName});
}
