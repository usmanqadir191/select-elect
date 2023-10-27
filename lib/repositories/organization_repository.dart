import 'dart:developer';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_party/add_party_model.dart';

class OrganizationRepository extends ApiHelper {
  ///add/create organization api function
  ///
  Future<GeneralResponseModel?> createOrganizationRepo(
      AddPartyModel addOrganizationModel) async {
    dynamic resultData = await super.post(
        "create organization",
        super.getApiUrls()[createOrganization]!,
        super.getAuthHeader(), <String, dynamic>{
      "name": addOrganizationModel.partyDetails.partyName,
      "level_id": addOrganizationModel.partyDetails.partyLevel?.id,
      "organization_type_id":
          addOrganizationModel.partyDetails.organizationType?.id.toString(),
      "partisanship":
          addOrganizationModel.partyDetails.partisanship == "Partisan"
              ? "1"
              : "0",
      "party_affiliation_id":
          addOrganizationModel.partyDetails.partyAffiliation?.id.toString(),
      "organization_ideology_id":
          addOrganizationModel.partyDetails.organizationIdeology?.id.toString(),
      "email": addOrganizationModel.partyContactInfo?.emails ?? [],
      "phone_number": addOrganizationModel.partyContactInfo?.phone ?? [],
      "address": addOrganizationModel.partyDetails.address,
      "about": addOrganizationModel.partyDetails.about,
      "mission_statement": addOrganizationModel.partyDetails.missionStatement,
      "website_link": addOrganizationModel.partyContactInfo?.officialWebsite,
      "facebook_link": addOrganizationModel.partyContactInfo?.fbLink,
      "twitter_link": addOrganizationModel.partyContactInfo?.twitterLink,
      "linked_in_link": addOrganizationModel.partyContactInfo?.linkedinLink,
      "youtube_link": addOrganizationModel.partyContactInfo?.ytLink,
      "page_type": PageTypeEnums.Organization.name
    });
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///get organizations listing api function
  ///
  Future<GeneralResponseModel?> getMyOrganizationsRepo(
      {Map<String, dynamic>? queryParams =
          ApiHelper.defaultQueryParams}) async {
    try {
      dynamic resultData = await super.get(
          "get my organizations",
          super
              .getApiUrls()[getOrganizations]!
              .replace(queryParameters: queryParams),
          super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get organizations listing exception => ${e.toString()}");
      return null;
    }
  }

  ///get organization detail api function
  ///
  Future<GeneralResponseModel?> getOrganizationDetailRepo(int id) async {
    try {
      dynamic resultData = await super.get(
          "get organization detail",
          Uri.parse("${super.getApiUrls()[getOrganizationDetail]!}$id"),
          super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("get organization detail exception => ${e.toString()}");
      return null;
    }
  }

  ///update organization's details api function
  ///
  Future<GeneralResponseModel?> updateOrganizationDetailsRequest(
      AddPartyModel addOrganizationModel) async {
    dynamic resultData = await super.put(
        "updateOrganizationDetail",
        Uri.parse(
            "${super.getApiUrls()[updateOrganizationDetails]!}${addOrganizationModel.currentPartyId}"),
        super.getAuthHeader(),
        <String, dynamic>{
          "name": addOrganizationModel.partyDetails.partyName,
          "level_id": addOrganizationModel.partyDetails.partyLevel?.id,
          "organization_type_id":
              addOrganizationModel.partyDetails.organizationType?.id.toString(),
          "partisanship":
              addOrganizationModel.partyDetails.partisanship == "Partisan"
                  ? "1"
                  : "0",
          "party_affiliation_id":
              addOrganizationModel.partyDetails.partyAffiliation?.id.toString(),
          "organization_ideology_id": addOrganizationModel
              .partyDetails.organizationIdeology?.id
              .toString(),
          "address": addOrganizationModel.partyDetails.address,
          "about": addOrganizationModel.partyDetails.about,
          "mission_statement":
              addOrganizationModel.partyDetails.missionStatement,
          "page_type": PageTypeEnums.Organization.name
        });
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///update organization's contact info api function
  ///
  Future<GeneralResponseModel?> updateOrganizationContactInfoRequest(
      AddPartyModel addOrganizationModel) async {
    Map<String, dynamic> body = {
      "phone_number": addOrganizationModel.partyContactInfo?.phone,
      "email": addOrganizationModel.partyContactInfo?.emails,
      "website_link": addOrganizationModel.partyContactInfo?.officialWebsite,
      "facebook_link": addOrganizationModel.partyContactInfo?.fbLink,
      "twitter_link": addOrganizationModel.partyContactInfo?.twitterLink,
      "linked_in_link": addOrganizationModel.partyContactInfo?.linkedinLink,
      "youtube_link": addOrganizationModel.partyContactInfo?.ytLink,
      "page_type": PageTypeEnums.Organization.name
    };
    dynamic resultData = await super.put(
        "updateOrganizationContactInfo",
        Uri.parse(
            "${super.getApiUrls()[updateOrganizationDetails]!}${addOrganizationModel.currentPartyId}"),
        super.getAuthHeader(),
        <String, dynamic>{
          "phone_number": addOrganizationModel.partyContactInfo?.phone ?? [],
          "email": addOrganizationModel.partyContactInfo?.emails ?? [],
          "website_link":
              addOrganizationModel.partyContactInfo?.officialWebsite,
          "facebook_link": addOrganizationModel.partyContactInfo?.fbLink,
          "twitter_link": addOrganizationModel.partyContactInfo?.twitterLink,
          "linked_in_link": addOrganizationModel.partyContactInfo?.linkedinLink,
          "youtube_link": addOrganizationModel.partyContactInfo?.ytLink,
          "page_type": PageTypeEnums.Organization.name
        });
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }
}
