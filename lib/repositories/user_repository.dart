import 'dart:developer';
import 'dart:io';

import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/user_local_model.dart';

class UserRepository extends ApiHelper {
  ///function to upload banner or profile images for user/voter
  Future<GeneralResponseModel?>? uploadProfileOrBannerImagesRepo(
      File? profileImage, File? bannerImage) async {
    try {
      dynamic resultData = await super.profileBannerImageUpload(
          super.getApiUrls()[uploadProfileBannerImages]!,
          super.getAuthHeader(),
          profileImage,
          bannerImage,
          null);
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
          super.getAuthHeader(), <String, dynamic>{
        "is_profile": profileImage,
        "is_banner": bannerImage
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in remove user profile or banner image => ${e.toString()}");
      return null;
    }
  }

  ///repository function to update the
  ///user profile
  Future<GeneralResponseModel?>? updateUserProfileRepo(
      UserLocalModel userLocalModel) async {
    try {
      dynamic resultData = await super.post(
          "updateUserProfile",
          super.getApiUrls()[updateUserProfile]!,
          super.getAuthHeader(), <String, dynamic>{
        "user_id": userLocalModel.userId,
        "first_name": userLocalModel.firstName,
        "last_name": userLocalModel.lastName,
        "dob": userLocalModel.dob,
        "address": userLocalModel.address,
        "party_affiliation_id": userLocalModel.partyAffiliation?.id?.toString(),
        "gender": userLocalModel.gender,
        "about": userLocalModel.about
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in update user details api => ${e.toString()}");
      return null;
    }
  }

  ///add user's device for notifications
  ///
  ///function to remove profile, banner image or both
  Future<GeneralResponseModel?>? addDeviceToUserList(
      String deviceId, String deviceToken, String deviceType) async {
    try {
      dynamic resultData = await super.post(
          "addDeviceToUserList",
          super.getApiUrls()[addUserDevice]!,
          super.getAuthHeader(), <String, String>{
        "udid": deviceId.toString(),
        "device_token": deviceToken.toString(),
        "type": deviceType.toString()
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in adding device api repo function => ${e.toString()}");
      return null;
    }
  }

  ///function to get user's profile details
  Future<GeneralResponseModel?>? getProfileDetailRepo(int id) async {
    try {
      dynamic resultData = await super.get(
          "getUserProfileDetails",
          Uri.parse("${super.getApiUrls()[userDetails]!}$id"),
          super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in get profile details of user/voter => ${e.toString()}");
      return null;
    }
  }

  ///
  ///API function to get my timeline listing
  ///
  Future<GeneralResponseModel?> getMyTimeLineListing(int id,
      {int? page = 1,
      int? perPage = 15,
      bool? isGeneral = false,
      int? isPublic = 0}) async {
    try {
      dynamic resultData = await super.get(
          "postsListing",
          super.getApiUrls()[postListing]!.replace(
              queryParameters: super.getNewsFeedParams(id,
                  isGeneral: isGeneral,
                  page: page,
                  perPage: perPage,
                  isPublic: isPublic,
                  isPrivate: isPublic == 1 ? 0 : 1)),
          super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in get timeline repo => ${e.toString()}");
      return null;
    }
  }

  ///
  ///API function to get my timeline listing
  ///
  Future<GeneralResponseModel?> getUserMediaRepo(int id,
      {int? page = 1, int? perPage = 15}) async {
    try {
      dynamic resultData = await super.get(
          "postsListing",
          super
              .getApiUrls()[userMedia]!
              .replace(queryParameters: {"userable_id": id.toString()}),
          super.getAuthHeader());
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in get timeline repo => ${e.toString()}");
      return null;
    }
  }

  ///logout user from server
  ///
  ///function to remove profile, banner image or both
  Future<GeneralResponseModel?>? logoutFromServerRepo(String deviceId) async {
    try {
      dynamic resultData = await super.post("logout",
          super.getApiUrls()[logout]!, super.getAuthHeader(), <String, String>{
        "udid": deviceId.toString(),
      });
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in logout repo => ${e.toString()}");
      return null;
    }
  }
}
