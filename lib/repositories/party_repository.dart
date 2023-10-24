import 'dart:developer';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_party/add_party_model.dart';

class PartyRepository extends ApiHelper {
  ///API function to get party detail related data of the
  ///app like states, levels and party affiliations
  ///
  Future<GeneralResponseModel?> getPartyDetailRelatedDataRepo(
      {Map<String, dynamic>? queryParams}) async {
    dynamic resultData = await super.get("getParty detail related data",
        super.getApiUrls()[partyDetailsRelated]!, super.defaultHeader);
    return GeneralResponseModel.fromJson(resultData);
  }

  ///add politician api function
  ///
  Future<GeneralResponseModel?> createPartyRepo(
      AddPartyModel addPartyModel) async {
    dynamic resultData = await super.post(
        "create party",
        super.getApiUrls()[createParty]!,
        super.getAuthHeader(), <String, dynamic>{
      "name": addPartyModel.partyDetails.partyName,
      "level_id": addPartyModel.partyDetails.partyLevel?.id.toString(),
      "party_affiliation_id":
          addPartyModel.partyDetails.partyAffiliation?.id.toString(),
      "state_id": addPartyModel.partyDetails.state?.id.toString(),
      "county_id": addPartyModel.partyDetails.county?.id.toString(),
      "ideology": addPartyModel.partyDetails.ideology?.id.toString(),
      "mission_statement": addPartyModel.partyDetails.missionStatement,
      "email": addPartyModel.partyContactInfo?.emails ?? [],
      "phone_number": addPartyModel.partyContactInfo?.phone ?? [],
      "address": "Johar Town, Lahore",
      "about": addPartyModel.partyDetails.about,
      "website_link": addPartyModel.partyContactInfo?.officialWebsite,
      "facebook_link": addPartyModel.partyContactInfo?.fbLink,
      "twitter_link": addPartyModel.partyContactInfo?.twitterLink,
      "linked_in_link": addPartyModel.partyContactInfo?.linkedinLink,
      "youtube_link": addPartyModel.partyContactInfo?.ytLink,
      "page_type": PageTypeEnums.Political_Party.name.replaceAll("_", " ")
    });
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///get parties listing api function
  ///
  Future<GeneralResponseModel?> getMyPartiesRepo(
      {Map<String, dynamic>? queryParams =
          ApiHelper.defaultQueryParams}) async {
    dynamic resultData = await super.get(
        "get my parties",
        super.getApiUrls()[getMyParties]!.replace(queryParameters: queryParams),
        super.getAuthHeader());
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///get party detail api function
  ///
  Future<GeneralResponseModel?> getPartyDetailRepo(int id) async {
    dynamic resultData = await super.get(
        "get party detail",
        Uri.parse("${super.getApiUrls()[getPartyDetail]!}$id"),
        super.getAuthHeader());
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///get Associated Politician

  Future<GeneralResponseModel?> getAssociatePolitician(
      {Map<String, dynamic>? queryParams =
          ApiHelper.defaultQueryParams}) async {
    dynamic resultData = await super.get(
        "get party Associated Politicians",
        super
            .getApiUrls()[getAssociatedPolitician]!
            .replace(queryParameters: queryParams),
        super.getAuthHeader());
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }
}
