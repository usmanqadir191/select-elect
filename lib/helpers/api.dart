import 'dart:convert';
import 'dart:developer';
import 'dart:io';

import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/utils/util.dart';

class ApiHelper {
  ///base url for APIs request
  ///
  String testingUrl = baseUrl;

  ///Authentication API's end points
  ///
  String loginWithEmail = "auth/login";
  String loginWithPhone = "auth/login/phone_number";
  String signUpWithEmail = "register";
  String signUpWithPhone = "register/phone_number";
  String signUpWithGoogle = "auth/social_signup";
  String loginWithGoogle = "auth/social_login";
  String forgotPassword = "auth/forgot";
  String changePassword = "auth/change_password";
  String isPhoneSignedUp = "auth/verify_phone_number";
  String resetPassword = "auth/password_reset";
  String uploadProfileBannerImages = "auth/upload-user-images";
  String deleteUserImages = "auth/delete-user-images";
  String updateUserProfile = "auth/update_profile";
  String addUserDevice = "user/device";
  String userDetails = "user/";
  String logout = "logout";

  ///politician related end points
  ///
  String createPolitician = "politicians";
  String getPoliticiansListing = "politicians/";
  String getPoliticianDetail = "politicians/";
  String updatePoliticianDetail = "politicians/";
  String addProfessionalExperience = "professional-details";
  String updateProfessionalExperience = "professional-details/";
  String deleteProfessionalExperience = "professional-details/";
  String addEducation = "education-details";
  String updateEducationDetail = "education-details/";
  String deleteEducationDetail = "education-details/";
  String addVolunteerExperience = "volunteer-details";
  String updateVolunteer = "volunteer-details/";
  String deleteVolunteerExperience = "volunteer-details/";
  String addPoliticalExperience = "political-details";
  String updatePoliticalExperience = "political-details/";
  String deletePoliticalExperience = "political-details/";
  String announceCandidacy = "candidate-details";
  String deleteCandidacy = "candidate-details/";
  String candidacyRelatedData = "candidate-details/related";
  String compareCandidates = "compare_candidates";

  ///counties and state related apis end points
  ///
  String getCounties = "counties/";
  String getStates = "states";
  String partyDetailsRelated = "parties/related";

  ///party related end points
  ///
  String createParty = "parties";
  String getMyParties = "parties";
  String getPartyDetail = "parties/";

  ///app config end point
  ///
  String appConfig = "app-config";

  ///vendor related end points
  ///
  String createVendor = "vendors";
  String myVendorsListing = "vendors/";
  String getVendorOrBusinessDetail = "vendors/";
  String updateVendorOrBusinessDetail = "vendors/";

  ///organization related end points
  ///
  String createOrganization = "organizations";
  String getOrganizations = "organizations";
  String getOrganizationDetail = "organizations/";
  String updateOrganizationDetails = "organizations/";

  ///delete pages API
  ///
  String deletePage = "delete_page";

  ///common end points
  ///
  String uploadProfileOrBannerImage = "upload-image";
  String uploadVerificationDocument = "upload-document";
  String updateVerificationDocument = "upload-document/";
  String removePageImages = "remove-image";
  String follow = "follow";
  String unFollow = "unfollow";
  String like = "like";
  String unlike = "unlike";
  String statesData = "stats_data/";
  String endorse = "endorse";

  ///positions
  ///
  String getPositions = "positions/";

  ///find your ballot api end point
  ///
  String findYourBallot = "positions/search";

  ///discover section apis
  ///
  String discover = "discovers/";

  ///notification apis
  ///
  String notificationsListing = "notifications";
  String markAsReadNotification = "notifications/";
  String saveUserDevice = "user/device";

  ///position on issues end points
  ///
  String createIssue = "position-issue";
  String deleteIssue = "position-issue/";
  String updatePositionOnIssue = "position-issue/";
  String reorderIssues = "sort-position-issues";
  String positionOnIssuesRelated = "position-issue/related?";

  ///volunteer apis
  ///
  String becomeVolunteer = "volunteers";
  String updateVolunteerStatus = "approve-volunteer";

  ///posts end points
  ///
  String createPost = 'posts';
  String postListing = 'posts';
  String updatePost = 'posts/';
  String deletePost = 'posts/';

  ///function to get request URI
  ///
  Map<String, Uri> getApiUrls() {
    return <String, Uri>{
      ///authentication URIs
      loginWithEmail: Uri.parse("$testingUrl/$loginWithEmail"),
      signUpWithEmail: Uri.parse("$testingUrl/$signUpWithEmail"),
      signUpWithGoogle: Uri.parse("$testingUrl/$signUpWithGoogle"),
      loginWithGoogle: Uri.parse("$testingUrl/$loginWithGoogle"),
      signUpWithPhone: Uri.parse("$testingUrl/$signUpWithPhone"),
      loginWithPhone: Uri.parse("$testingUrl/$loginWithPhone"),
      forgotPassword: Uri.parse("$testingUrl/$forgotPassword"),
      changePassword: Uri.parse("$testingUrl/$changePassword"),
      resetPassword: Uri.parse("$testingUrl/$resetPassword"),
      isPhoneSignedUp: Uri.parse("$testingUrl/$isPhoneSignedUp"),
      uploadProfileBannerImages:
          Uri.parse("$testingUrl/$uploadProfileBannerImages"),
      deleteUserImages: Uri.parse("$testingUrl/$deleteUserImages"),
      updateUserProfile: Uri.parse("$testingUrl/$updateUserProfile"),
      addUserDevice: Uri.parse("$testingUrl/$addUserDevice"),
      userDetails: Uri.parse("$testingUrl/$userDetails"),
      logout: Uri.parse("$testingUrl/$logout"),

      ///politician URIs
      createPolitician: Uri.parse("$testingUrl/$createPolitician"),
      getPoliticiansListing: Uri.parse("$testingUrl/$getPoliticiansListing"),
      getPoliticianDetail: Uri.parse("$testingUrl/$getPoliticianDetail"),
      updatePoliticianDetail: Uri.parse("$testingUrl/$updatePoliticianDetail"),
      addProfessionalExperience:
          Uri.parse("$testingUrl/$addProfessionalExperience"),
      updateProfessionalExperience:
          Uri.parse("$testingUrl/$updateProfessionalExperience"),
      addEducation: Uri.parse("$testingUrl/$addEducation"),
      updateEducationDetail: Uri.parse("$testingUrl/$updateEducationDetail"),
      addVolunteerExperience: Uri.parse("$testingUrl/$addVolunteerExperience"),
      updateVolunteer: Uri.parse("$testingUrl/$updateVolunteer"),
      addPoliticalExperience: Uri.parse("$testingUrl/$addPoliticalExperience"),
      updatePoliticalExperience:
          Uri.parse("$testingUrl/$updatePoliticalExperience"),
      announceCandidacy: Uri.parse("$testingUrl/$announceCandidacy"),
      deleteCandidacy: Uri.parse("$testingUrl/$deleteCandidacy"),
      candidacyRelatedData: Uri.parse("$testingUrl/$candidacyRelatedData"),
      compareCandidates: Uri.parse("$testingUrl/$compareCandidates"),

      ///App config URIs
      ///
      appConfig: Uri.parse("$testingUrl/$appConfig"),
      getCounties: Uri.parse("$testingUrl/$getCounties"),
      partyDetailsRelated: Uri.parse("$testingUrl/$partyDetailsRelated"),

      ///party related URIs
      createParty: Uri.parse("$testingUrl/$createParty"),
      getMyParties: Uri.parse("$testingUrl/$getMyParties"),
      getPartyDetail: Uri.parse("$testingUrl/$getPartyDetail"),

      ///Vendors(businesses) related URIs
      createVendor: Uri.parse("$testingUrl/$createVendor"),
      myVendorsListing: Uri.parse("$testingUrl/$myVendorsListing"),

      ///organization related URIs
      createOrganization: Uri.parse("$testingUrl/$createOrganization"),
      getOrganizations: Uri.parse("$testingUrl/$getOrganizations"),
      getOrganizationDetail: Uri.parse("$testingUrl/$getOrganizationDetail"),

      ///common end point uris
      ///
      uploadProfileOrBannerImage:
          Uri.parse("$testingUrl/$uploadProfileOrBannerImage"),
      uploadVerificationDocument:
          Uri.parse("$testingUrl/$uploadVerificationDocument"),
      updateVerificationDocument:
          Uri.parse("$testingUrl/$updateVerificationDocument"),
      deletePage: Uri.parse("$testingUrl/$deletePage"),
      removePageImages: Uri.parse("$testingUrl/$removePageImages"),
      follow: Uri.parse("$testingUrl/$follow"),
      unFollow: Uri.parse("$testingUrl/$unFollow"),
      like: Uri.parse("$testingUrl/$like"),
      unlike: Uri.parse("$testingUrl/$unlike"),
      statesData: Uri.parse("$testingUrl/$statesData"),
      endorse: Uri.parse("$testingUrl/$endorse"),

      ///positions or candidate related Uris
      ///
      getPositions: Uri.parse("$testingUrl/$getPositions"),

      ///find your ballot api end point
      ///
      findYourBallot: Uri.parse("$testingUrl/$findYourBallot"),

      ///discover section apis
      ///
      discover: Uri.parse("$testingUrl/$discover"),

      ///notification section api uris
      ///
      notificationsListing: Uri.parse("$testingUrl/$notificationsListing"),
      markAsReadNotification: Uri.parse("$testingUrl/$markAsReadNotification"),
      saveUserDevice: Uri.parse("$testingUrl/$saveUserDevice"),

      ///position on issues repo
      ///
      createIssue: Uri.parse("$testingUrl/$createIssue"),
      deleteIssue: Uri.parse("$testingUrl/$deleteIssue"),
      reorderIssues: Uri.parse("$testingUrl/$reorderIssues"),
      updatePositionOnIssue: Uri.parse("$testingUrl/$updatePositionOnIssue"),
      positionOnIssuesRelated:
          Uri.parse("$testingUrl/$positionOnIssuesRelated"),

      ///volunteer URIs
      becomeVolunteer: Uri.parse("$testingUrl/$becomeVolunteer"),
      updateVolunteerStatus: Uri.parse("$testingUrl/$updateVolunteerStatus"),

      ///posts related URIs
      createPost: Uri.parse("$testingUrl/$createPost"),
      updatePost: Uri.parse("$testingUrl/$updatePost"),
      deletePost: Uri.parse("$testingUrl/$deletePost"),
      postListing: Uri.parse("$testingUrl/$postListing"),
    };
  }

  ///headers without auth token
  ///
  Map<String, String> defaultHeader = {
    "Accept": "application/json",
    "Content-Type": "application/json",
    // "Accept-Language": "en-US"
  };

  ///find your ballot default params
  ///
  Map<String, dynamic> findYourBallotParams = {
    "address": "kansas,usa",
    "page": "1",
    "perPage": "10",
    "year": "${DateTime.now().year}",
  };

  Map<String, dynamic> getFindYourBallotParams(String address, String year) {
    findYourBallotParams.update("address", (value) => address);
    findYourBallotParams.update("year", (value) => year);
    return findYourBallotParams;
  }

  ///function to get header with token
  ///
  Map<String, String> getAuthHeader() {
    String token = Get.find<UserController>().token.value;
    return <String, String>{
      "Content-Type": "application/json",
      "Accept": "application/json",
      // "Accept-Language": "en-US",
      "charset": "UTF-8",
      "Authorization": "Bearer $token",
    };
  }

  Map<String, String> followersListingDefaultParams = {
    "page": "1",
    "perPage": "10",
    "action": "Followers",
    "type": "Page",
  };

  Map<String, String> newsFeedParams = {"page": "1", "perPage": "15"};

  ///get newsFeedParams
  ///
  Map<String, String> getNewsFeedParams(int? id,
      {int? page, int? perPage, bool? isGeneral}) {
    Map<String, String> params = {};
    params.addAll(newsFeedParams);
    if (page != null) {
      params.update("page", (value) => page.toString());
    }
    if (perPage != null) {
      params.update("perPage", (value) => perPage.toString());
    }
    if (isGeneral != null && isGeneral) {
      params.addAll({"is_general": "1"});
    }
    if (id != null) {
      params.addAll({"user_id": "$id"});
    }
    return params;
  }

  /// get custom states listing params
  ///
  getCustomStatesListingParams(
      {int? page,
      int? perPage,
      String? action,
      String? type,
      int? id,
      String? actionType}) {
    Map<String, String> params = followersListingDefaultParams;
    if (page != null) {
      params.update("page", (value) => page.toString());
    }
    if (perPage != null) {
      params.update("perPage", (value) => perPage.toString());
    }
    if (action != null) {
      params.update("action", (value) => action);
    }
    if (type != null) {
      params.update("type", (value) => type);
    }
    if (actionType != null) {
      params.addAll({"action_type": actionType});
    }
    params.addAll({"id": "$id"});
    return params;
  }

  ///function to get header with token
  ///
  Map<String, String> getImageHeaders() {
    String token = Get.find<UserController>().token.value;
    return <String, String>{
      "Content-Type":
          "multipart/form-data; boundary=<calculated when request is sent>",
      "Accept": "*/*",
      // "Accept-Language": "en-US",
      "charset": "UTF-8",
      "Authorization": "Bearer $token",
    };
  }

  ///default query params for listing/index apis
  ///
  static const Map<String, String> defaultQueryParams = {
    "sortField": "created_at",
    "sortOrder": "Desc",
    "perPage": "10",
    "page": "1"
  };

  ///default query params for listing/index apis
  ///
  static Map<String, dynamic> discoverApiParams = {
    "searchKeyword": "",
    "perPage": "10",
    "page": "1"
  };

  static getDiscoverQueryParams(
      {int? page,
      int? perPage,
      String? searchKeyword,
      String? pageType,
      bool? isGeneralSearch}) {
    Map<String, dynamic> params = {};
    if (page != null) {
      params.addAll({"page": page.toString()});
    }
    if (perPage != null) {
      params.addAll({"perPage": perPage.toString()});
    }
    if (searchKeyword?.isNotEmpty ?? false) {
      params.addAll({"searchKeyword": searchKeyword});
    }
    if (pageType != null) {
      params.addAll({"pageType": pageType});
    }
    if (isGeneralSearch == true) {
      params.addAll({"is_general": "1"});
    }
    return params;
  }

  static getQueryParamsWithCustomPage(int pageNumber,
      {int? perPage = 12,
      String? sortingOrder = "Desc",
      String? sortField = "created_at",
      int? isPublic}) {
    Map<String, String> params = {};
    params.addAll(defaultQueryParams);
    params.update("page", (value) => pageNumber.toString());
    params.update("perPage", (value) => perPage.toString());
    params.update("sortField", (value) => sortField.toString());
    if (isPublic != null) {
      params.addAll({"is_public": isPublic.toString()});
    }
    return params;
  }

  getPositionsParams(
    int? levelId,
    stateId,
    countyId,
    cityId,
    String? year,
    bool? withTree,
  ) {
    Map<String, dynamic> params = {};
    if (withTree != null) {
      params.addAll({"with_tree": withTree.toString()});
    }
    if (levelId != null) {
      params.addAll({"level_id": levelId.toString()});
    }
    if (stateId != null) {
      params.addAll({
        "state_id": stateId.toString(),
      });
    }
    if (countyId != null) {
      params.addAll({
        "county_id": countyId.toString(),
      });
    }
    if (cityId != null) {
      params.addAll({
        "city_id": cityId.toString(),
      });
    }
    if (year != null) {
      params.addAll({
        "year": year,
      });
    }
    return params;
  }

  ///get customQueryParams For listing pagination
  ///
  getCustomQueryParams({Map<String, String>? customQueryParams}) {
    defaultQueryParams.addAll(customQueryParams ?? {});
  }

  ///get type request
  ///
  Future<dynamic> get(
      String apiName, Uri uri, Map<String, String>? header) async {
    log("Header = ${header ?? defaultHeader}");
    log("uri = ${header ?? uri}");
    bool internetAvailable = await internetAvailabilityCheck(false);
    if (internetAvailable) {
      try {
        http.Response response = await http.get(
          uri,
          headers: header ?? defaultHeader,
        );
        log("API => Get => Link => ${uri.toString()}");
        bool responseGood = await responseIsGoodCheck(apiName, response);
        if (responseGood) {
          log(response.body);
          return jsonDecode(response.body);
        } else if (jsonDecode(response.body)['message'] != null) {
          return {
            "status": {
              "success": false,
              "message": jsonDecode(response.body)['message']
            }
          };
        } else {
          return null;
        }
      } catch (e) {
        if (e.toString().contains("Failed host lookup")) {
          Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          return null;
        }
      }
    } else {
      Util.showErrorSnackBar(AppTexts.internetNotAvailable);
      return null;
    }
  }

  ///put type request
  ///
  Future<dynamic> put(String apiName, Uri uri, Map<String, String>? header,
      Map<String, dynamic>? body) async {
    bool internetAvailable = await internetAvailabilityCheck(false);

    if (internetAvailable) {
      try {
        log("body data => ${body.toString()}");
        http.Response response = await http.put(uri,
            headers: header ?? defaultHeader, body: jsonEncode(body));
        log("API => Put => Link => ${uri.toString()}");
        log("API => Put => data => ${response.body}");
        bool responseGood = await responseIsGoodCheck(apiName, response);
        if (responseGood) {
          return jsonDecode(response.body);
        } else if (jsonDecode(response.body)['message'] != null) {
          return {
            "status": {
              "success": false,
              "message": jsonDecode(response.body)['message']
            }
          };
        } else {
          return null;
        }
      } catch (e) {
        log("exception in putt => ${e.toString()}");
        if (e.toString().contains("Failed host lookup")) {
          Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          return null;
        }
      }
    } else {
      return null;
    }
  }

  ///post type request
  ///
  Future<dynamic> post(
    String apiName,
    Uri uri,
    Map<String, String>? header,
    Map<String, dynamic> body,
  ) async {
    log("Body = $body");
    log("Header = ${header ?? defaultHeader}");
    log("Url = $uri");
    bool internetAvailable = await internetAvailabilityCheck(false);
    if (internetAvailable) {
      try {
        http.Response responseData = await http.post(
          uri,
          headers: header ?? defaultHeader,
          body: jsonEncode(body),
        );
        log("API => Post => Link => ${uri.toString()}");
        log("API => Post => response => ${responseData.body}");
        bool responseGood = await responseIsGoodCheck(apiName, responseData);
        if (responseGood) {
          return jsonDecode(responseData.body);
        } else if (jsonDecode(responseData.body)['message'] != null) {
          return {
            "status": {
              "success": false,
              "message": jsonDecode(responseData.body)['message']
            }
          };
        } else {
          return null;
        }
      } catch (e) {
        if (e.toString().contains("Failed host lookup")) {
          Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          return null;
        } else {
          log("Exception -> $apiName -> $e");
          return null;
        }
      }
    } else {
      Util.showErrorSnackBar(AppTexts.internetNotAvailable);
      return null;
    }
  }

  ///delete type request
  ///
  Future<dynamic> delete(
    String apiName,
    Uri uri,
    Map<String, String>? header,
  ) async {
    bool internetAvailable = await internetAvailabilityCheck(false);

    if (internetAvailable) {
      try {
        http.Response response = await http.delete(
          uri,
          headers: header ?? defaultHeader,
        );
        log("API => Delete => Link => ${uri.toString()}");
        log("API => Delete => data => ${response.body}");
        bool responseGood = await responseIsGoodCheck(apiName, response);
        if (responseGood) {
          return jsonDecode(response.body);
        } else if (jsonDecode(response.body)['message'] != null) {
          return {
            "status": {
              "success": false,
              "message": jsonDecode(response.body)['message']
            }
          };
        } else {
          return null;
        }
      } catch (e) {
        log("exception in delete => ${e.toString()}");
        if (e.toString().contains("Failed host lookup")) {
          Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          return null;
        }
      }
    } else {
      return null;
    }
  }

  Future<dynamic> profileBannerImageUpload(
      Uri uri,
      Map<String, String>? header,
      File? profileImage,
      File? bannerImage,
      Map<String, String>? fieldsData) async {
    bool internetAvailable = await internetAvailabilityCheck(false);
    if (internetAvailable) {
      try {
        http.MultipartRequest request = http.MultipartRequest("POST", uri);
        if (profileImage != null) {
          String temp = p.extension(profileImage.path).replaceAll(".", "");
          http.MultipartFile multipartFile = await http.MultipartFile.fromPath(
            'profile_image',
            profileImage.path,
            contentType: MediaType(
              'image',
              temp,
            ),
          );
          request.files.add(multipartFile);
        }
        if (bannerImage != null) {
          String temp = p.extension(bannerImage.path).replaceAll(".", "");
          http.MultipartFile multipartFile = await http.MultipartFile.fromPath(
            'banner_image',
            bannerImage.path,
            contentType: MediaType(
              'image',
              temp,
            ),
          );
          request.files.add(multipartFile);
        }
        if (fieldsData != null) {
          request.fields.addAll(fieldsData);
        }
        request.headers.addAll(header!);
        http.StreamedResponse streamedResponse = await request.send();
        var response = await http.Response.fromStream(streamedResponse);
        if (kDebugMode) {
          print(response.body);
          print(response.statusCode);
        }
        return jsonDecode(response.body);
      } catch (e) {
        Util.dismiss();
        log("Exception in upload profile and banner images${e.toString()}");
        if (e.toString().contains("Failed host lookup")) {
          Util.showErrorSnackBar("internet_not_available".tr);
          return null;
        }
      }
    } else {
      return null;
    }
  }

  Future<dynamic> createPostMultiPartRequest(
      Uri uri,
      Map<String, String>? header,
      List<File> files,
      Map<String, String>? fieldsData) async {
    bool internetAvailable = await internetAvailabilityCheck(false);
    if (internetAvailable) {
      try {
        http.MultipartRequest request = http.MultipartRequest("POST", uri);
        for (int i = 0; i < files.length; i++) {
          String temp = p.extension(files[i].path).replaceAll(".", "");
          http.MultipartFile multipartFile = await http.MultipartFile.fromPath(
            'media[$i][media_file]',
            files[i].path,
            contentType: MediaType(
              'image',
              temp,
            ),
          );
          request.files.add(multipartFile);
        }
        if (fieldsData != null) {
          request.fields.addAll(fieldsData);
        }
        request.headers.addAll(header!);
        if (kDebugMode) {
          print("Files");
          print(request.files.map((e) => e.field));
          print("Fields");
          print(request.fields);
        }
        http.StreamedResponse streamedResponse = await request.send();
        var response = await http.Response.fromStream(streamedResponse);
        if (kDebugMode) {
          print(response.body);
          print(response.statusCode);
        }
        return jsonDecode(response.body);
      } catch (e) {
        Util.dismiss();
        log("Exception in create post repo${e.toString()}");
        if (e.toString().contains("Failed host lookup")) {
          Util.showErrorSnackBar("internet_not_available".tr);
          return null;
        }
      }
    } else {
      return null;
    }
  }

  ///function to check the response validation
  ///
  Future<bool> responseIsGoodCheck(
      String apiName, http.Response response) async {
    if (response.statusCode == 404) {
      log("********* Response 404 *********");
      log(apiName);
      log("404==>> ${response.body}.");
      return false;
    } else if (response.statusCode == 422) {
      log("********* Response 422 *********");
      log(apiName);
      log("422=>> ${response.body}.");
      return true;
    } else if (response.statusCode == 400) {
      log("********* Response 400 *********");
      log(apiName);
      log(response.body.toString());
      // log("${response.body}.");
      return true;
    } else if (response.statusCode == 403) {
      log("********* Response 403 *********");
      log(apiName);
      // log("${response.body}.");
      return true;
    } else if (response.statusCode == 401) {
      log("********* Response 401 *********");
      log(apiName);
      // // log("${response.body}.");
      // await Get.find<AuthController>().logoutLocally();
      // Get.offAllNamed(routeSplash);
      return true;
    } else if (response.statusCode == 200 || response.statusCode == 201) {
      log("********* Response Is Good *********");
      log(apiName);
      // log("${response.body}.");
      return true;
    } else if (response.statusCode == 202) {
      log("********* Response 202 *********");
      log(apiName);
      // // log("${response.body}.");
      return true;
    } else {
      log("********* Response ${response.statusCode} UnConfigure *********");
      log(apiName);
      // // log("${response.body}.");
      return false;
    }
  }

  ///function to check the internet availability
  ///
  Future<bool> internetAvailabilityCheck(bool fromInternetCheckScreen) async {
    var connectivityResult = await (Connectivity().checkConnectivity());
    if (connectivityResult == ConnectivityResult.mobile ||
        connectivityResult == ConnectivityResult.ethernet ||
        connectivityResult == ConnectivityResult.other ||
        connectivityResult == ConnectivityResult.wifi) {
      return true;
    } else {
      Util.showErrorSnackBar(AppTexts.internetNotAvailable);
      if (fromInternetCheckScreen == false) {
        ///TODO of go to internet not available route
      }
      return false;
    }
  }
}
