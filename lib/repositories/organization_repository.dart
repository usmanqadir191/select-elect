import 'dart:developer';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_vendor/add_vendor_model.dart';

class OrganizationRepository extends ApiHelper {
  ///add organization api function
  ///
  Future<GeneralResponseModel?> createOrganizationRepo(
      AddVendorModel addVendorModel) async {
    dynamic resultData = await super.post(
        "create organization",
        super.getApiUrls()[createOrganization]!,
        super.getAuthHeader(), <String, dynamic>{
      "name": "Google",
      "level_id": "1",
      "partisanship": "1",
      "party_affiliation_id": "1",
      "organization_ideology_id": "1",
      "email": [],
      "phone_number": [],
      "address": "JoharTown, Lahore",
      "about":
          "Kevin Jeffrey Clash (born September 17, 1960) is an American puppeteer, director and producer known for puppeteering Elmo on Sesame Street from 1985 to 2012. He also performed puppets for Labyrinth, Dinosaurs, Oobi, and various Muppet productions.Clash developed an interest in puppetry at an early age and, in his teen years, performed for local television children's shows in his hometown of Baltimore, Maryland. He joined the cast of Captain Kangaroo in the early 1980s and began performing on Sesame Street in 1984.",
      "mission_statement":
          "Kevin Jeffrey Clash (born September 17, 1960) is an American puppeteer, director and producer known for puppeteering Elmo on Sesame Street from 1985 to 2012.",
      "website_link": "www.greelogix.com",
      "facebook_link": "www.facebook.com",
      "twitter_link": "www.twitter.com",
      "linked_in_link": "www.linkedin.com",
      "youtube_link": "www.youtube.com",
      "page_type": "Organization"
    });
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///add politicians listing api function
  ///
  Future<GeneralResponseModel?> getMyOrganizationsRepo() async {
    dynamic resultData = await super.get("get my organizations",
        super.getApiUrls()[myVendorsListing]!, super.getAuthHeader());
    log(resultData.toString());
    return GeneralResponseModel.fromJson(resultData);
  }
}
