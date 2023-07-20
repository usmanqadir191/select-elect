import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/model/local/add_politician/official_info_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/add_politician/politician_name_model.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';

class AddPoliticianMD {
  PoliticianNameMD? politicianNames;
  OfficialInfoModel? officialInfo;
  List<PoliticalExperienceModel>? politicalExperiences;
  List<ProfessionalExperienceModel>? professionalExperiences;
  List<EducationModel>? educations;
  List<VolunteerWorkExpModel>? volunteerWorks;

  AddPoliticianMD(
      {this.politicianNames,
      this.officialInfo,
      this.politicalExperiences,
      this.professionalExperiences,
      this.educations,
      this.volunteerWorks});
}
