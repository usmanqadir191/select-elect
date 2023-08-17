import 'dart:developer';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_politician/add_politician.dart';

class PoliticianRepository extends ApiHelper {
  ///add politician api function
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
      log("create/add politician exception => {e.toString()}");
      return null;
    }
  }

  ///get politicians listing api function
  ///
  Future<GeneralResponseModel?> getPoliticiansRepo() async {
    try {
      dynamic resultData = await super.get("get politician",
          super.getApiUrls()[getPoliticiansListing]!, super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get politicians exception => {e.toString()}");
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
      log("get politician detail exception => {e.toString()}");
      return null;
    }
  }
}
