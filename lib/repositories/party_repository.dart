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
    Map<String, dynamic> body = <String, dynamic>{
      "name": addPartyModel.partyDetails.partyName,
      "level_id": addPartyModel.partyDetails.partyLevel?.id.toString(),
      "party_affiliation_id":
          addPartyModel.partyDetails.partyAffiliation != null
              ? addPartyModel.partyDetails.partyAffiliation!.id.toString()
              : null,
      "ideology": addPartyModel.partyDetails.ideology?.id.toString(),
      "mission_statement": addPartyModel.partyDetails.missionStatement,
      "email": addPartyModel.partyContactInfo?.emails ?? [],
      "phone_number": addPartyModel.partyContactInfo?.phone ?? [],
      "about": addPartyModel.partyDetails.about,
      "website_link": addPartyModel.partyContactInfo?.officialWebsite,
      "facebook_link": addPartyModel.partyContactInfo?.fbLink,
      "twitter_link": addPartyModel.partyContactInfo?.twitterLink,
      "linked_in_link": addPartyModel.partyContactInfo?.linkedinLink,
      "youtube_link": addPartyModel.partyContactInfo?.ytLink,
      "page_type": PageTypeEnums.Political_Party.name.replaceAll("_", " ")
    };
    if (addPartyModel.partyDetails.partyLevel?.name?.toLowerCase() == "state") {
      body.addAll(
          {"state_id": addPartyModel.partyDetails.state?.id.toString()});
    } else if (addPartyModel.partyDetails.partyLevel?.name?.toLowerCase() ==
        "municipal") {
      body.addAll({
        "county_id": addPartyModel.partyDetails.county?.id.toString(),
      });
    }
    dynamic resultData = await super.post("create party",
        super.getApiUrls()[createParty]!, super.getAuthHeader(), body);
    log("createPartyDATAAAAA--->${resultData.toString()}");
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
    return GeneralResponseModel.fromJson(resultData);
  }

  ///get party detail api function
  ///
  Future<GeneralResponseModel?> getPartyDetailRepo(int id) async {
    dynamic resultData = await super.get(
        "get party detail",
        Uri.parse("${super.getApiUrls()[getPartyDetail]!}$id"),
        super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///update organization's details api function
  ///
  Future<GeneralResponseModel?> updatePartyDetailsRepo(
      AddPartyModel updatePartyModel) async {
    Map<String, dynamic> body = <String, dynamic>{
      "name": updatePartyModel.partyDetails.partyName,
      "level_id": updatePartyModel.partyDetails.partyLevel?.id,
      "party_affiliation_id":
          updatePartyModel.partyDetails.affiliation?.id.toString(),
      "ideology": updatePartyModel.partyDetails.ideology?.id.toString(),
      "address": updatePartyModel.partyDetails.address,
      "about": updatePartyModel.partyDetails.about,
      "mission_statement": updatePartyModel.partyDetails.missionStatement,
      "page_type": PageTypeEnums.Political_Party.name.replaceAll("_", " ")
    };
    if (updatePartyModel.partyDetails.partyLevel?.name?.toLowerCase() ==
        "state") {
      body.addAll(
          {"state_id": updatePartyModel.partyDetails.state?.id.toString()});
    } else if (updatePartyModel.partyDetails.partyLevel?.name?.toLowerCase() ==
        "municipal") {
      body.addAll(
          {"state_id": updatePartyModel.partyDetails.state?.id.toString()});
      body.addAll({
        "county_id": updatePartyModel.partyDetails.county?.id.toString(),
      });
    }
    dynamic resultData = await super.put(
        "updatePartyDetail",
        Uri.parse(
            "${super.getApiUrls()[updateParty]!}${updatePartyModel.currentPartyId}"),
        super.getAuthHeader(),
        body);
    return GeneralResponseModel.fromJson(resultData);
  }

  ///update organization's contact info api function
  ///
  Future<GeneralResponseModel?> updatePartyContactInfoRequest(
      AddPartyModel updatePartyModel) async {
    dynamic resultData = await super.put(
        "updatePartyContactInfo",
        Uri.parse(
            "${super.getApiUrls()[updateParty]!}${updatePartyModel.currentPartyId}"),
        super.getAuthHeader(),
        <String, dynamic>{
          "phone_number": updatePartyModel.partyContactInfo?.phone ?? [],
          "email": updatePartyModel.partyContactInfo?.emails ?? [],
          "name": updatePartyModel.partyDetails.partyName,
          "website_link": updatePartyModel.partyContactInfo?.officialWebsite,
          "facebook_link": updatePartyModel.partyContactInfo?.fbLink,
          "twitter_link": updatePartyModel.partyContactInfo?.twitterLink,
          "linked_in_link": updatePartyModel.partyContactInfo?.linkedinLink,
          "youtube_link": updatePartyModel.partyContactInfo?.ytLink,
          "page_type": PageTypeEnums.Political_Party.name.replaceAll("_", " ")
        });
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
    return GeneralResponseModel.fromJson(resultData);
  }
}
