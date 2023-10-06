import 'dart:developer';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';
import 'package:select_elect/model/local/add_politician/announce_candidacy_model.dart';
import 'package:select_elect/model/local/add_politician/education_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/add_politician/professional_exp_model.dart';
import 'package:select_elect/model/local/add_politician/volunteer_work_exp_model.dart';

class PoliticianRepository extends ApiHelper {
  ///add/create politician api function
  ///
  Future<GeneralResponseModel?> createPoliticianRepo(
      AddPoliticianMD addPoliticianMD) async {
    try {
      dynamic resultData = await super.post(
          "create politician",
          super.getApiUrls()[createPolitician]!,
          super.getAuthHeader(), <String, dynamic>{
        "first_name": addPoliticianMD.politicianNames!.firstName,
        "middle_name": addPoliticianMD.politicianNames!.middleName,
        "last_name": addPoliticianMD.politicianNames!.lastName,
        "suffix": addPoliticianMD.politicianNames!.suffix,
        "prefix": addPoliticianMD.politicianNames!.prefix,
        "gender": addPoliticianMD.officialInfo!.gender,
        "about": addPoliticianMD.officialInfo!.about,
        "email": addPoliticianMD.officialInfo!.email,
        "dob": addPoliticianMD.officialInfo!.dateOfBirth,
        "phone_number": addPoliticianMD.officialInfo!.phoneNumber,
        "address": addPoliticianMD.officialInfo!.streetAddress,
        "website_link": addPoliticianMD.officialInfo!.officialWebsite,
        "facebook_link": addPoliticianMD.officialInfo!.facebookLink,
        "twitter_link": addPoliticianMD.officialInfo!.twitterLink,
        "linked_in_link": addPoliticianMD.officialInfo!.linkedinLink,
        "youtube_link": addPoliticianMD.officialInfo!.youtubeLink,
        "page_type": "Politician",
        "is_official": "0"
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("create/add politician exception => ${e.toString()}");
      return null;
    }
  }

  ///get politicians listing api function
  ///
  Future<GeneralResponseModel?> getPoliticiansRepo(
      {Map<String, dynamic>? queryParams =
          ApiHelper.defaultQueryParams}) async {
    try {
      dynamic resultData = await super.get(
          "getPoliticiansListing",
          super
              .getApiUrls()[getPoliticiansListing]!
              .replace(queryParameters: queryParams),
          super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get politicians exception => ${e.toString()}");
      return null;
    }
  }

  ///get politician detail api function
  ///
  Future<GeneralResponseModel?> getPoliticianDetailRepo(int id) async {
    try {
      dynamic resultData = await super.get(
          "get politician detail",
          Uri.parse("${super.getApiUrls()[getPoliticianDetail]!}$id"),
          super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get politician detail exception => ${e.toString()}");
      return null;
    }
  }

  ///add politician professional experience api function
  ///
  Future<GeneralResponseModel?> addProfessionalExperienceRepo(
      ProfessionalExperienceModel professionalExperienceModel,
      {bool? isUpdate = false}) async {
    try {
      dynamic body = {
        "user_id": professionalExperienceModel.userId,
        "job_title": professionalExperienceModel.jobTitle,
        "company_name": professionalExperienceModel.company,
        "state_id": professionalExperienceModel.state?.id.toString(),
        "start_year": professionalExperienceModel.startYear,
        "end_year": professionalExperienceModel.endYear,
        "role_description": professionalExperienceModel.roleDescription
      };
      dynamic resultData = isUpdate!
          ? await super.put(
              "updateProfessionalExperience",
              Uri.parse(
                  "${super.getApiUrls()[updateProfessionalExperience]!}${professionalExperienceModel.id}"),
              super.getAuthHeader(),
              body)
          : await super.post(
              "addProfessionalExperience",
              super.getApiUrls()[addProfessionalExperience]!,
              super.getAuthHeader(),
              body);
      log("result data => ${resultData.toString()}");
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("add professional experience exception => ${e.toString()}");
      return null;
    }
  }

  ///add politician educational achievements api function
  ///
  Future<GeneralResponseModel?> addEducationalAchievementsRepo(
      EducationModel educationModel,
      {bool? isUpdate = false}) async {
    try {
      dynamic body = {
        "user_id": educationModel.userId,
        "degree_title": educationModel.degreeTitle,
        "school": educationModel.schoolOrInstitute,
        "state_id": educationModel.state?.id.toString(),
        "start_year": educationModel.startYear,
        "end_year": educationModel.endYear
      };
      dynamic resultData = isUpdate!
          ? await super.put(
              "updateEducationalDetails",
              Uri.parse(
                  "${super.getApiUrls()[updateEducationDetail]!}${educationModel.id}"),
              super.getAuthHeader(),
              body)
          : await super.post("addEducationalDetails",
              super.getApiUrls()[addEducation]!, super.getAuthHeader(), body);
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("add educational details exception => ${e.toString()}");
      return null;
    }
  }

  ///add politician volunteer detail api function
  ///
  Future<GeneralResponseModel?> addVolunteerDetailRepo(
      VolunteerWorkExpModel volunteerWorkExpModel,
      {bool? isUpdate = false}) async {
    try {
      dynamic body = {
        "user_id": volunteerWorkExpModel.userId,
        "volunteer_title": volunteerWorkExpModel.volunteerTitle,
        "organization_name": volunteerWorkExpModel.organization,
        "state_id": volunteerWorkExpModel.state?.id.toString(),
        "start_year": volunteerWorkExpModel.startYear,
        "end_year": volunteerWorkExpModel.endYear,
        "role_description": volunteerWorkExpModel.roleDescription
      };
      dynamic resultData = isUpdate!
          ? await super.put(
              "updateVolunteerDetails",
              Uri.parse(
                  "${super.getApiUrls()[updateVolunteer]!}${volunteerWorkExpModel.id}"),
              super.getAuthHeader(),
              body,
            )
          : await super.post(
              "addVolunteerDetails",
              super.getApiUrls()[addVolunteerExperience]!,
              super.getAuthHeader(),
              body,
            );
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("${isUpdate! ? "update" : "add"} volunteer experience exception => ${e.toString()}");
      return null;
    }
  }

  ///add politician political experience api function
  ///
  Future<GeneralResponseModel?> addPoliticalExperienceRepo(
      PoliticalExperienceModel politicalExperienceModel,
      {bool? isUpdate = false}) async {
    try {
      dynamic body = {
        "user_id": politicalExperienceModel.userId,
        "is_elected": politicalExperienceModel.wasElected == true ? "1" : "0",
        "position": politicalExperienceModel.positionName,
        "state_id": politicalExperienceModel.state?.id.toString(),
        "start_year": politicalExperienceModel.startYear,
        "end_year": politicalExperienceModel.endYear,
        "election_type_id":
            politicalExperienceModel.typeOfElection?.id.toString(),
        "party_affiliation_id":
            politicalExperienceModel.partyAffiliation?.id.toString(),
      };
      dynamic resultData = isUpdate!
          ? await super.put(
              "updatePoliticalExperience",
              Uri.parse(
                  "${super.getApiUrls()[updatePoliticalExperience]!}${politicalExperienceModel.id}"),
              super.getAuthHeader(),
              body)
          : await super.post(
              "addPoliticalExperience",
              super.getApiUrls()[addPoliticalExperience]!,
              super.getAuthHeader(),
              body);
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("${isUpdate! ? "update" : "add"} political experience exception => ${e.toString()}");
      return null;
    }
  }

  ///announce politician candidacy api function
  ///
  Future<GeneralResponseModel?> announceCandidacyRepo(
      AnnounceCandidacyModel announceCandidacyModel) async {
    try {
      dynamic resultData = await super.post(
          "announceCandidacy",
          super.getApiUrls()[announceCandidacy]!,
          super.getAuthHeader(), <String, dynamic>{
        "user_id": announceCandidacyModel.userId.toString(),
        "election_year": announceCandidacyModel.electionYear,
        "election_type_id": announceCandidacyModel.positionLevel?.id.toString(),
        "state_id": announceCandidacyModel.state?.id?.toString() ?? "0",
        "county_id": announceCandidacyModel.county?.id.toString(),
        "position_id": announceCandidacyModel.position?.id,
        "party_affiliation_id":
            announceCandidacyModel.partyAffiliation?.id?.toString() ?? "0"
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("announce candidacy exception => ${e.toString()}");
      return null;
    }
  }

  ///update politician names api function
  ///
  Future<GeneralResponseModel?> updatePoliticianNamesRepo(
      AddPoliticianMD addPoliticianMD) async {
    try {
      dynamic resultData = await super.put(
          "updatePoliticianNames",
          Uri.parse(
              "${super.getApiUrls()[updatePoliticianDetail]!}${addPoliticianMD.id}"),
          super.getAuthHeader(),
          <String, dynamic>{
            "first_name": addPoliticianMD.politicianNames!.firstName,
            "last_name": addPoliticianMD.politicianNames!.lastName,
            "middle_name": addPoliticianMD.politicianNames!.middleName,
            "dob": addPoliticianMD.officialInfo?.dateOfBirth,
            "suffix": addPoliticianMD.politicianNames!.suffix,
            "prefix": addPoliticianMD.politicianNames!.prefix,
          });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("update personal info likes names politician exception => ${e.toString()}");
      return null;
    }
  }

  ///update politician names api function
  ///
  Future<GeneralResponseModel?> updatePoliticianOfficialInfoRepo(
      AddPoliticianMD addPoliticianMD) async {
    try {
      dynamic resultData = await super.put(
          "updatePoliticianOfficialInfo",
          Uri.parse(
              "${super.getApiUrls()[updatePoliticianDetail]!}${addPoliticianMD.id}"),
          super.getAuthHeader(),
          <String, dynamic>{
            "first_name": addPoliticianMD.politicianNames?.firstName,
            "last_name": addPoliticianMD.politicianNames?.lastName,
            "about": addPoliticianMD.officialInfo!.about,
            "email": addPoliticianMD.officialInfo!.email,
            "dob": addPoliticianMD.officialInfo!.dateOfBirth,
            "gender": addPoliticianMD.officialInfo!.gender,
            "phone_number": addPoliticianMD.officialInfo!.phoneNumber,
            "address": addPoliticianMD.officialInfo!.streetAddress,
            "website_link": addPoliticianMD.officialInfo!.officialWebsite,
            "facebook_link": addPoliticianMD.officialInfo!.facebookLink,
            "twitter_link": addPoliticianMD.officialInfo!.twitterLink,
            "linked_in_link": addPoliticianMD.officialInfo!.linkedinLink,
            "youtube_link": addPoliticianMD.officialInfo!.youtubeLink,
            "page_type": "Politician",
          });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("update official politician exception => ${e.toString()}");
      return null;
    }
  }

  ///delete experiences repo function
  ///
  Future<GeneralResponseModel?> deleteExperiencesRepo(Uri url) async {
    try {
      dynamic resultData =
          await super.delete(url.path, url, super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("delete experiences exception => ${e.toString()}");
      return null;
    }
  }

  ///delete candidacy repo function
  ///
  Future<GeneralResponseModel?> deleteCandidacyDetails(int id) async {
    try {
      dynamic resultData = await super.delete(
          "",
          Uri.parse("${super.getApiUrls()[deleteCandidacy]!}$id"),
          super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("delete candidacy exception => ${e.toString()}");
      return null;
    }
  }
}
