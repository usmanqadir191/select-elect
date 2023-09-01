import 'dart:developer';
import 'dart:io';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_politician/verification_model.dart';

class CommonRepository extends ApiHelper {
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

  Future<GeneralResponseModel?>? addUpdateVerificationDocumentsRepo(
      VerificationModel verificationModel,
      {bool? isUpdate = false}) async {
    try {
      dynamic resultData = isUpdate!
          ? await super.put(
              "updateVerificationDocuments",
              Uri.parse(
                  "${super.getApiUrls()[updateVerificationDocument]!}${verificationModel.id}"),
              super.getAuthHeader(),
              verificationModel.toJson())
          : await super.post(
              "uploadVerificationDocuments",
              super.getApiUrls()[uploadVerificationDocument]!,
              super.getAuthHeader(),
              verificationModel.toJson());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in upload verification documents => ${e.toString()}");
      return null;
    }
  }
}
