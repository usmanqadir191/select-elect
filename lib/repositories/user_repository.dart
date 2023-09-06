import 'dart:developer';
import 'dart:io';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class UserRepository extends ApiHelper {
  ///function to upload banner or profile images for user/voter
  Future<GeneralResponseModel?>? uploadProfileOrBannerImagesRepo(
      File? profileImage, File? bannerImage) async {
    try {
      dynamic resultData = await super.profileBannerImageUpload(
          super.getApiUrls()[uploadProfileBannerImages]!,
          super.getAuthHeader(),
          profileImage,
          bannerImage, <String, String>{});
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in upload user profile or banner image => ${e.toString()}");
      return null;
    }
  }

  ///function to remove profile, banner image or both
  Future<GeneralResponseModel?>? removeProfileOrBannerImagesRepo(
      int profileImage, int bannerImage) async {
    try {
      dynamic resultData = await super.post(
          "removeUserImages",
          super.getApiUrls()[deleteUserImages]!,
          super.getAuthHeader(), <String, String>{
        "is_profile": profileImage.toString(),
        "is_banner": bannerImage.toString()
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in remove user profile or banner image => ${e.toString()}");
      return null;
    }
  }
}
