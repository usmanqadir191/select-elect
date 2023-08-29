import 'dart:developer';
import 'dart:io';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class MediaUploadRepository extends ApiHelper {
  Future<GeneralResponseModel?>? uploadProfileOrBannerImagesRepo(
      String userId, File? profileImage, File? bannerImage, String type) async {
    try {
      dynamic resultData = await super.profileBannerImageUpload(
          super.getApiUrls()[uploadProfileOrBannerImage]!,
          super.getAuthHeader(),
          profileImage,
          bannerImage,
          <String, String>{"user_id": userId, "page_type": type});
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in upload profile or banner image => ${e.toString()}");
      return null;
    }
  }
}
