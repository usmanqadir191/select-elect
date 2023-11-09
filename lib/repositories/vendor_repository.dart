import 'dart:developer';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_vendor/add_vendor_model.dart';

class VendorRepository extends ApiHelper {
  ///add vendor/business api function
  ///
  Future<GeneralResponseModel?> createVendorRepo(AddVendorModel addVendorModel) async {
    dynamic resultData = await super.post("create vendor",
        super.getApiUrls()[createVendor]!, super.getAuthHeader(), <String, dynamic>{
      "name": addVendorModel.vendorDetailModel?.vendorName,
      "is_union_shop": addVendorModel.vendorDetailModel?.isUnionShop.toString(),
      "about": addVendorModel.vendorDetailModel?.about,
      "email": addVendorModel.vendorContactInfo?.emails?.isNotEmpty == true
          ? addVendorModel.vendorContactInfo?.emails![0]
          : null,
      "phone_number": addVendorModel.vendorContactInfo?.phone?.isNotEmpty == true
          ? addVendorModel.vendorContactInfo?.phone![0]
          : null,
      "city_id": addVendorModel.vendorDetailModel?.cityId,
      "state_id": addVendorModel.vendorDetailModel?.stateId,
      "services": addVendorModel.vendorDetailModel?.servicesTag,
      "address": addVendorModel.vendorContactInfo?.address,
      "website_link": addVendorModel.vendorContactInfo?.officialWebsite,
      "facebook_link": addVendorModel.vendorContactInfo?.fbLink,
      "twitter_link": addVendorModel.vendorContactInfo?.twitterLink,
      "linked_in_link": addVendorModel.vendorContactInfo?.linkedinLink,
      "youtube_link": addVendorModel.vendorContactInfo?.ytLink,
      "page_type": PageTypeEnums.Business.name
    });
    return GeneralResponseModel.fromJson(resultData);
  }

  ///add politicians listing api function
  ///
  Future<GeneralResponseModel?> getMyVendorsRepo(
      {Map<String, dynamic>? queryParams = ApiHelper.defaultQueryParams}) async {
    dynamic resultData = await super.get(
        "get my vendors",
        super.getApiUrls()[myVendorsListing]!.replace(queryParameters: queryParams),
        super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///get vendor or business detail api function
  ///
  Future<GeneralResponseModel?> getVendorOrBusinessDetailRepo(int id) async {
    dynamic resultData = await super.get(
        "get vendor/business detail",
        Uri.parse("${super.getApiUrls()[getVendorOrBusinessDetail]!}$id"),
        super.getAuthHeader());
    return GeneralResponseModel.fromJson(resultData);
  }

  ///add vendor api function
  ///
  Future<GeneralResponseModel?> updateVendorPersonalInfoRepo(
      AddVendorModel addVendorModel) async {
    log("name==> ${addVendorModel.vendorDetailModel?.vendorName}");
    dynamic resultData = await super.put(
        "update vendor personal info",
        Uri.parse(
            "${super.getApiUrls()[updateVendorOrBusinessDetail]!}${addVendorModel.selectedVendorId}"),
        super.getAuthHeader(),
        <String, dynamic>{
          "name": addVendorModel.vendorDetailModel?.vendorName,
          "is_union_shop": addVendorModel.vendorDetailModel?.isUnionShop.toString(),
          "about": addVendorModel.vendorDetailModel?.about,
          "address": addVendorModel.vendorContactInfo?.address,
          "page_type": PageTypeEnums.Business.name
        });
    return GeneralResponseModel.fromJson(resultData);
  }

  ///add vendor api function
  ///
  Future<GeneralResponseModel?> updateVendorBusinessContactInfoRepo(
      AddVendorModel addVendorModel) async {
    dynamic resultData = await super.put(
        "update vendor contact info",
        Uri.parse(
            "${super.getApiUrls()[updateVendorOrBusinessDetail]!}${addVendorModel.selectedVendorId}"),
        super.getAuthHeader(),
        <String, dynamic>{
          "email": addVendorModel.vendorContactInfo?.emails?.isNotEmpty == true
              ? addVendorModel.vendorContactInfo?.emails![0]
              : null,
          "phone_number": addVendorModel.vendorContactInfo?.phone?.isNotEmpty == true
              ? addVendorModel.vendorContactInfo?.phone![0]
              : null,
          "website_link": addVendorModel.vendorContactInfo?.officialWebsite,
          "facebook_link": addVendorModel.vendorContactInfo?.fbLink,
          "twitter_link": addVendorModel.vendorContactInfo?.twitterLink,
          "linked_in_link": addVendorModel.vendorContactInfo?.linkedinLink,
          "youtube_link": addVendorModel.vendorContactInfo?.ytLink,
          "page_type": PageTypeEnums.Business.name
        });
    return GeneralResponseModel.fromJson(resultData);
  }
}
