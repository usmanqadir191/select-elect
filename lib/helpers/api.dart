import 'dart:convert';
import 'dart:developer';
import 'dart:io';
import 'package:connectivity_plus/connectivity_plus.dart';
import 'package:flutter/foundation.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:http_parser/http_parser.dart';
import 'package:path/path.dart' as p;
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/constants/constants.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/local_compare_filters_model.dart';
import 'package:select_elect/utils/util.dart';

class ApiHelper {
  ///base url for APIs request
  ///
  String baseURL = baseUrlForDevelopment;
  String baseURLState = baseUrlForStateCity;
  String devBaseURL = baseUrlForDevelopment;
  String stagingTestingBaseURL = baseUrlForStaging;
  String imagesBaseUrl = imagesBaseUrlDev;
  String imagesDevBaseURL = imagesBaseUrlDev;

  ///Authentication APIs end points
  ///
  String loginWithEmail = "auth/login";
  String loginWithPhone = "auth/login/phone_number";
  String signUpWithEmail = "register";
  String signUpWithPhone = "register/phone_number";
  String signUpWithGoogle = "auth/social_signup";
  String loginWithGoogle = "auth/social_login";
  String forgotPassword = "auth/forgot";
  String changePassword = "auth/change_password";
  String appleLogin = "auth/apple-login";
  String isPhoneSignedUp = "auth/verify_phone_number";
  String resetPassword = "auth/password_reset";
  String uploadProfileBannerImages = "auth/upload-user-images";
  String deleteUserImages = "auth/delete-user-images";
  String updateUserProfile = "auth/update_profile";
  String addUserDevice = "user/device";
  String userDetails = "user/";
  String logout = "auth/logout";
  String deactivateAccount = "deactivate-account";
  String reportApplicationProblem = "app-reports";
  String block = "block-account";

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
  String updateParty = "parties/";
  String getAssociatedPolitician = "get-associated-politicians";
  String uploadManifesto = "upload-manifesto";

  ///app config end point
  ///
  String appConfig = "app-config";

  ///Business related end points
  ///
  String createVendor = "businesses";
  String myVendorsListing = "businesses/";
  String getVendorOrBusinessDetail = "businesses/";
  String updateVendorOrBusinessDetail = "businesses/";

  ///Business- Product end point
  ///
  String createProduct = "products";
  String editProduct = "products/";
  String getBusinessProduct = "products";
  String getProductDetail = "products";
  String deleteProduct = "products";
  String getTopProducts = "get-top-products";
  String getCategories = "categories";
  String changeProductStatus = "change-product-status";

  ///Business- Cart end point
  ///
  String createOrder = "orders";
  String orderDetails = "orders";
  String orderListing = "orders";
  String orderListingBusiness = "get-business-orders";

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
  String markAsReadUnReadNotification = "notifications/mark-as";

  String saveUserDevice = "user/device";

  ///position on issues end points
  ///
  String createIssue = "issues";
  String deleteIssue = "issues/";
  String updatePositionOnIssue = "issues/";
  String reorderIssues = "sort-issues";
  String positionOnIssuesRelated = "issue/related?";
  String issuesListing = "issues";
  String getIssueDetails = "issues/";

  ///volunteer apis
  ///
  String becomeVolunteer = "volunteers";
  String updateVolunteerStatus = "approve-volunteer";
  String getVolunteer = "get-volunteer";

  ///posts end points
  ///
  String createPost = 'posts';
  String postListing = 'posts';
  String updatePost = 'posts/';
  String deletePost = 'posts/';
  String getPostDetail = 'posts/';
  String userMedia = 'media/';
  String getPostCommentsLikes = 'get-post-comment-likers';
  String deleteMedia = 'delete-media';
  String changeCommentStatus = 'post-comments-status';
  String voteOnPoll = 'vote';
  String sharePost = 'post-share';
  String postSharesListing = 'post-share-users-list';

  ///comments end points
  ///
  String addComment = "comments";
  String updateComment = "comments/";
  String deleteComment = "comments/";
  String getComments = "get-post-comments";
  String hideShowComment = "hide-show-comment";

  ///Job
  String postJob = "jobs";
  String getJobList = "jobs";
  String getJobDetail = "jobs";
  String deleteJob = "jobs";
  String updateJob = "jobs";

  ///Members
  String addMember = "add-member";
  String getMembersVolunteer = "page-members-volunteers";
  String pageMember = "page-users";
  String removeMember = "delete-member";
  String memberStatusUpdate = "member-status-update";

  ///Meeting
  String addMeeting = "meetings";
  String getMeetings = "meetings";
  String showMeeting = "meetings/";
  String removeMeetings = "meetings";
  String sendMeetingMinutes = "send-meeting-minutes";
  String updateMeeting = "meetings/";

  ///events end point
  ///
  String createEvent = "events";
  String updateEvent = "events/";
  String deleteEvent = "events/";
  String getEvents = "events";
  String showEvent = "events/";
  String sendGoingRequest = "send-going-request";
  String addEventMembers = "add-event-members";

  ///Report the content
  ///
  String reportTheContent = "reports";

  ///app-setting
  ///
  String appSettings = "app-settings";

  ///states
  String getStatesJson = "states.json";

  ///get user pages
  String getUserPages = "get-user-pages";

  ///function to change update the base url
  ///
  updateBaseUrl(String? url) {
    baseURL = url ?? stagingTestingBaseURL;
  }

  ///function to change update the base url
  ///
  updateImagesBaseUrl(String? url) {
    imagesBaseUrl = url ?? imagesBaseUrlTestingStaging;
  }

  ///function to get request URI
  ///
  Map<String, Uri> getApiUrls() {
    return <String, Uri>{
      ///authentication URIs
      loginWithEmail: Uri.parse("$baseURL/$loginWithEmail"),
      signUpWithEmail: Uri.parse("$baseURL/$signUpWithEmail"),
      signUpWithGoogle: Uri.parse("$baseURL/$signUpWithGoogle"),
      loginWithGoogle: Uri.parse("$baseURL/$loginWithGoogle"),
      signUpWithPhone: Uri.parse("$baseURL/$signUpWithPhone"),
      loginWithPhone: Uri.parse("$baseURL/$loginWithPhone"),
      forgotPassword: Uri.parse("$baseURL/$forgotPassword"),
      changePassword: Uri.parse("$baseURL/$changePassword"),
      appleLogin: Uri.parse("$baseURL/$appleLogin"),
      resetPassword: Uri.parse("$baseURL/$resetPassword"),
      isPhoneSignedUp: Uri.parse("$baseURL/$isPhoneSignedUp"),
      uploadProfileBannerImages: Uri.parse("$baseURL/$uploadProfileBannerImages"),
      deleteUserImages: Uri.parse("$baseURL/$deleteUserImages"),
      updateUserProfile: Uri.parse("$baseURL/$updateUserProfile"),
      addUserDevice: Uri.parse("$baseURL/$addUserDevice"),
      userDetails: Uri.parse("$baseURL/$userDetails"),
      logout: Uri.parse("$baseURL/$logout"),
      block: Uri.parse("$baseURL/$block"),

      ///politician URIs
      createPolitician: Uri.parse("$baseURL/$createPolitician"),
      getPoliticiansListing: Uri.parse("$baseURL/$getPoliticiansListing"),
      getPoliticianDetail: Uri.parse("$baseURL/$getPoliticianDetail"),
      updatePoliticianDetail: Uri.parse("$baseURL/$updatePoliticianDetail"),
      addProfessionalExperience: Uri.parse("$baseURL/$addProfessionalExperience"),
      updateProfessionalExperience: Uri.parse("$baseURL/$updateProfessionalExperience"),
      addEducation: Uri.parse("$baseURL/$addEducation"),
      updateEducationDetail: Uri.parse("$baseURL/$updateEducationDetail"),
      addVolunteerExperience: Uri.parse("$baseURL/$addVolunteerExperience"),
      updateVolunteer: Uri.parse("$baseURL/$updateVolunteer"),
      addPoliticalExperience: Uri.parse("$baseURL/$addPoliticalExperience"),
      updatePoliticalExperience: Uri.parse("$baseURL/$updatePoliticalExperience"),
      announceCandidacy: Uri.parse("$baseURL/$announceCandidacy"),
      deleteCandidacy: Uri.parse("$baseURL/$deleteCandidacy"),
      candidacyRelatedData: Uri.parse("$baseURL/$candidacyRelatedData"),
      compareCandidates: Uri.parse("$baseURL/$compareCandidates"),

      ///App config URIs
      ///
      appConfig: Uri.parse("$baseURL/$appConfig"),
      getCounties: Uri.parse("$baseURL/$getCounties"),
      partyDetailsRelated: Uri.parse("$baseURL/$partyDetailsRelated"),

      ///party related URIs
      createParty: Uri.parse("$baseURL/$createParty"),
      getMyParties: Uri.parse("$baseURL/$getMyParties"),
      getPartyDetail: Uri.parse("$baseURL/$getPartyDetail"),
      getAssociatedPolitician: Uri.parse("$baseURL/$getAssociatedPolitician"),
      uploadManifesto: Uri.parse("$baseURL/$uploadManifesto"),

      ///Vendors(businesses) related URIs
      createVendor: Uri.parse("$baseURL/$createVendor"),
      myVendorsListing: Uri.parse("$baseURL/$myVendorsListing"),

      ///organization related URIs
      createOrganization: Uri.parse("$baseURL/$createOrganization"),
      getOrganizations: Uri.parse("$baseURL/$getOrganizations"),
      getOrganizationDetail: Uri.parse("$baseURL/$getOrganizationDetail"),

      ///common end point uris
      ///
      uploadProfileOrBannerImage: Uri.parse("$baseURL/$uploadProfileOrBannerImage"),
      uploadVerificationDocument: Uri.parse("$baseURL/$uploadVerificationDocument"),
      updateVerificationDocument: Uri.parse("$baseURL/$updateVerificationDocument"),
      deletePage: Uri.parse("$baseURL/$deletePage"),
      removePageImages: Uri.parse("$baseURL/$removePageImages"),
      follow: Uri.parse("$baseURL/$follow"),
      unFollow: Uri.parse("$baseURL/$unFollow"),
      like: Uri.parse("$baseURL/$like"),
      unlike: Uri.parse("$baseURL/$unlike"),
      statesData: Uri.parse("$baseURL/$statesData"),
      endorse: Uri.parse("$baseURL/$endorse"),

      ///positions or candidate related Uris
      ///
      getPositions: Uri.parse("$baseURL/$getPositions"),

      ///find your ballot api end point
      ///
      findYourBallot: Uri.parse("$baseURL/$findYourBallot"),

      ///discover section apis
      ///
      discover: Uri.parse("$baseURL/$discover"),

      ///notification section api uris
      ///
      notificationsListing: Uri.parse("$baseURL/$notificationsListing"),
      markAsReadUnReadNotification: Uri.parse("$baseURL/$markAsReadUnReadNotification"),
      saveUserDevice: Uri.parse("$baseURL/$saveUserDevice"),

      ///position on issues repo
      ///
      createIssue: Uri.parse("$baseURL/$createIssue"),
      deleteIssue: Uri.parse("$baseURL/$deleteIssue"),
      reorderIssues: Uri.parse("$baseURL/$reorderIssues"),
      updatePositionOnIssue: Uri.parse("$baseURL/$updatePositionOnIssue"),
      positionOnIssuesRelated: Uri.parse("$baseURL/$positionOnIssuesRelated"),
      issuesListing: Uri.parse("$baseURL/$issuesListing"),
      getIssueDetails: Uri.parse("$baseURL/$getIssueDetails"),

      ///volunteer URIs
      becomeVolunteer: Uri.parse("$baseURL/$becomeVolunteer"),
      updateVolunteerStatus: Uri.parse("$baseURL/$updateVolunteerStatus"),
      getVolunteer: Uri.parse("$baseURL/$getVolunteer"),

      ///posts related URIs
      createPost: Uri.parse("$baseURL/$createPost"),
      updatePost: Uri.parse("$baseURL/$updatePost"),
      deletePost: Uri.parse("$baseURL/$deletePost"),
      postListing: Uri.parse("$baseURL/$postListing"),
      getPostDetail: Uri.parse("$baseURL/$getPostDetail"),
      userMedia: Uri.parse("$baseURL/$userMedia"),
      addComment: Uri.parse("$baseURL/$addComment"),
      updateComment: Uri.parse("$baseURL/$updateComment"),
      getComments: Uri.parse("$baseURL/$getComments"),
      deleteComment: Uri.parse("$baseURL/$deleteComment"),
      getPostCommentsLikes: Uri.parse("$baseURL/$getPostCommentsLikes"),
      hideShowComment: Uri.parse("$baseURL/$hideShowComment"),
      deleteMedia: Uri.parse("$baseURL/$deleteMedia"),
      changeCommentStatus: Uri.parse("$baseURL/$changeCommentStatus"),
      voteOnPoll: Uri.parse("$baseURL/$voteOnPoll"),
      sharePost: Uri.parse("$baseURL/$sharePost"),
      postSharesListing: Uri.parse("$baseURL/$postSharesListing"),

      ///Jobs URIs
      postJob: Uri.parse("$baseURL/$postJob"),
      getJobList: Uri.parse("$baseURL/$getJobList"),
      getJobDetail: Uri.parse("$baseURL/$getJobDetail"),
      deleteJob: Uri.parse("$baseURL/$deleteJob"),

      ///Business - Product
      createProduct: Uri.parse("$baseURL/$createProduct"),
      editProduct: Uri.parse("$baseURL/$editProduct"),
      getBusinessProduct: Uri.parse("$baseURL/$getBusinessProduct"),
      getCategories: Uri.parse("$baseURL/$getCategories"),
      getProductDetail: Uri.parse("$baseURL/$getProductDetail"),
      deleteProduct: Uri.parse("$baseURL/$deleteProduct"),
      getTopProducts: Uri.parse("$baseURL/$getTopProducts"),
      changeProductStatus: Uri.parse("$baseURL/$changeProductStatus"),

      ///Business - Cart
      createOrder: Uri.parse("$baseURL/$createOrder"),
      orderDetails: Uri.parse("$baseURL/$orderDetails"),
      orderListing: Uri.parse("$baseURL/$orderListing"),
      orderListingBusiness: Uri.parse("$baseURL/$orderListingBusiness"),

      /// Member
      addMember: Uri.parse("$baseURL/$addMember"),
      getMembersVolunteer: Uri.parse("$baseURL/$getMembersVolunteer"),
      removeMember: Uri.parse("$baseURL/$removeMember"),
      pageMember: Uri.parse("$baseURL/$pageMember"),
      memberStatusUpdate: Uri.parse("$baseURL/$memberStatusUpdate"),

      ///Meeting
      addMeeting: Uri.parse("$baseURL/$addMeeting"),
      getMeetings: Uri.parse("$baseURL/$getMeetings"),
      showMeeting: Uri.parse("$baseURL/$showMeeting"),
      removeMeetings: Uri.parse("$baseURL/$removeMeetings"),
      sendMeetingMinutes: Uri.parse("$baseURL/$sendMeetingMinutes"),
      updateMeeting: Uri.parse("$baseURL/$updateMeeting"),

      ///events URIs
      ///
      createEvent: Uri.parse("$baseURL/$createEvent"),
      getEvents: Uri.parse("$baseURL/$getEvents"),
      updateEvent: Uri.parse("$baseURL/$updateEvent"),
      deleteEvent: Uri.parse("$baseURL/$deleteEvent"),
      showEvent: Uri.parse("$baseURL/$showEvent"),
      sendGoingRequest: Uri.parse("$baseURL/$sendGoingRequest"),
      addEventMembers: Uri.parse("$baseURL/$addEventMembers"),

      ///setting uri
      appSettings: Uri.parse("$baseURL/$appSettings"),

      ///deactivate account
      deactivateAccount: Uri.parse("$baseURL/$deactivateAccount"),

      ///report a app- problem
      reportApplicationProblem: Uri.parse("$baseURL/$reportApplicationProblem"),

      ///report the content
      ///
      reportTheContent: Uri.parse("$baseURL/$reportTheContent"),

      ///get states
      getStatesJson: Uri.parse("$baseURLState/$getStatesJson"),

      ///get userPages
      getUserPages: Uri.parse("$baseURL/$getUserPages"),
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
    "sortField": "created_at",
    "sortOrder": "Desc",
  };

  Map<String, String> newsFeedParams = {"page": "1", "perPage": "15"};

  ///get newsFeedParams
  ///
  Map<String, String> getNewsFeedParams(int? id,
      {int? page,
      int? perPage,
      bool? isGeneral,
      int? isPublic = 0,
      int? isPrivate = 0,
      int? issueId,
      int? sortingIndex}) {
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
    if (isPublic == 1 && issueId == null) {
      params.addAll({"is_public": "1"});
    }
    if (isPrivate == 1 && issueId == null) {
      params.addAll({"is_private": "1"});
    }
    if (issueId != null) {
      params.addAll({"issue_id": issueId.toString()});
    }
    if (sortingIndex != null && sortingIndex == 0) {
      params.addAll({"most_recent": "1"});
    }
    if (sortingIndex != null && sortingIndex == 2) {
      params.addAll({"most_comments": "1"});
    }
    if (sortingIndex != null && sortingIndex == 1) {
      params.addAll({"most_liked": "1"});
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
      String? actionType,
      bool? isShare = false}) {
    Map<String, String> params = {};
    params.addAll(followersListingDefaultParams);
    if (page != null) {
      params.update("page", (value) => page.toString());
    }
    if (perPage != null) {
      params.update("perPage", (value) => perPage.toString());
    }
    if (action != null) {
      params.update("action", (value) => action);
    }
    if (isShare == false) {
      params.addAll({"type": type ?? "User"});
    }

    if (actionType != null && isShare == false) {
      params.addAll({"action_type": actionType});
    }
    if (isShare == false) {
      params.addAll({"id": "$id"});
    } else {
      params.addAll({"post_id": "$id"});
    }
    return params;
  }

  ///function to get header with token
  ///
  Map<String, String> getImageHeaders() {
    String token = Get.find<UserController>().token.value;
    return <String, String>{
      "Content-Type": "multipart/form-data; boundary=<calculated when request is sent>",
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

  ///job query param
  static const Map<String, String> jobQueryParams = {
    "sortField": "created_at",
    "sortOrder": "Desc",
    "perPage": "10",
    "page": "1",
  };

  static getJobQueryParam({
    int? page = 1,
    int? perPage = 10,
    String? userId,
    bool? isGeneralSearch,
    int? stateId,
    int? cityId,
    String? jobTitle,
    String? jobType,
    String? salaryType,
    String? minSalary,
    String? maxSalary,
    String? posterType,
    String? posterName,
  }) {
    Map<String, dynamic> params = {};
    if (page != null) {
      params.addAll({"page": page.toString()});
    }
    if (perPage != null) {
      params.addAll({"perPage": perPage.toString()});
    }
    if (userId != null && userId.isNotEmpty) {
      params.addAll({"user_id": userId});
    }
    if (isGeneralSearch == true) {
      params.addAll({"is_general": "1"});
    }
    if (stateId != null) {
      params.addAll({"state_id": jsonEncode(stateId)});
    }
    if (cityId != null) {
      params.addAll({"city": jsonEncode(cityId)});
    }
    if (jobTitle != null && jobTitle.isNotEmpty) {
      params.addAll({"job_title": jobTitle});
    }
    if (jobType != null && jobType.isNotEmpty) {
      params.addAll({"job_type": jobType});
    }
    if (salaryType != null && salaryType.isNotEmpty) {
      params.addAll({"salary_type": salaryType});
    }
    if (minSalary != null && minSalary.isNotEmpty) {
      params.addAll({"min_salary": minSalary});
    }
    if (maxSalary != null && maxSalary.isNotEmpty) {
      params.addAll({"max_salary": maxSalary});
    }
    if (posterType != null && posterType.isNotEmpty) {
      params.addAll({"poster_type": posterType});
    }
    if (posterType != null && posterType.isNotEmpty) {
      params.addAll({"poster_type": posterType});
    }
    if (posterName != null && posterName.isNotEmpty) {
      params.addAll({"poster_name": posterName});
    }
    return params;
  }

  static getMeetingQueryParam({
    int? perPage = 15,
    int? page = 1,
    String? sortOrder = "Desc",
    String? sortField = "created_at",
    String? userId,
  }) {
    Map<String, dynamic> params = {};
    params.addAll({"sortOrder": sortOrder.toString()});
    params.addAll({"sortField": sortField.toString()});
    if (page != null) {
      params.addAll({"page": page.toString()});
    }
    if (perPage != null) {
      params.addAll({"perPage": perPage.toString()});
    }
    if (userId != null && userId.isNotEmpty) {
      params.addAll({"user_id": userId});
    }
    return params;
  }

  ///Business default param
  static const Map<String, String> productDefaultParam = {
    "perPage": "5",
    "sortOrder": "Desc",
    "sortField": "created_at",
  };

  ///Business - Product Query Param
  static getProductQueryParam(
      {int? perPage = 5,
      int? page = 1,
      String? sortOrder = "Desc",
      String? sortField = "created_at",
      String? businessId,
      String? productKeyword,
      int? isPublic,
      int? maxPrice,
      int? minPrice,
      int? subCategoryId,
      int? categoryId,
      int? topProducts,
      String? inActiveProduct}) {
    Map<String, dynamic> params = {};
    if (businessId != null && businessId.isNotEmpty) {
      params.addAll({"business_id": businessId});
    }
    if (page != null) {
      params.addAll({"page": page.toString()});
    }
    if (perPage != null) {
      params.addAll({"perPage": perPage.toString()});
    }
    if (sortOrder != null && sortOrder.isNotEmpty) {
      params.addAll({"sortOrder": sortOrder.toString()});
    }
    if (sortField != null && sortField.isNotEmpty) {
      params.addAll({"sortField": sortField.toString()});
    }

    if (isPublic != null) {
      params.addAll({"is_public": jsonEncode(isPublic)});
    }
    if (productKeyword != null && productKeyword.isNotEmpty) {
      params.addAll({"searchKeyword": productKeyword});
    }
    if (maxPrice != null) {
      params.addAll({"max_price": jsonEncode(maxPrice)});
    }
    if (minPrice != null) {
      params.addAll({"min_price": jsonEncode(minPrice)});
    }
    if (subCategoryId != null) {
      params.addAll({"sub_category_id": jsonEncode(subCategoryId)});
    }
    if (categoryId != null) {
      params.addAll({"category_id": jsonEncode(categoryId)});
    }
    if (inActiveProduct != null && inActiveProduct.isNotEmpty) {
      params.addAll({"inactive_products": inActiveProduct});
    }
    if (topProducts != null) {
      params.addAll({"top-products": "1"});
    }

    return params;
  }

  static getTopProductParam({String? businessId, int? isPublic, String? inActiveProduct}) {
    Map<String, dynamic> params = {};
    if (businessId != null && businessId.isNotEmpty) {
      params.addAll({"business_id": businessId});
    }

    if (isPublic != null) {
      params.addAll({"is_public": jsonEncode(isPublic)});
    }
    if (inActiveProduct != null && inActiveProduct.isNotEmpty) {
      params.addAll({"inactive_products": inActiveProduct});
    }

    return params;
  }

  ///Business - OrderListing Query Param
  static getOrderListingQueryParam({
    int? perPage = 10,
    int? page = 1,
    String? sortOrder,
    String? sortField,
    String? userId,
  }) {
    Map<String, dynamic> params = {};
    if (userId != null && userId.isNotEmpty) {
      params.addAll({"page": page.toString()});
    }
    if (userId != null && userId.isNotEmpty) {
      params.addAll({"user_id": userId});
    }
    if (perPage != null) {
      params.addAll({"perPage": perPage.toString()});
    }
    if (sortOrder != null && sortOrder.isNotEmpty) {
      params.addAll({"sortOrder": sortOrder.toString()});
    }
    if (sortField != null && sortField.isNotEmpty) {
      params.addAll({"sortField": sortField.toString()});
    }
    return params;
  }

  ///Business - Search Query Param
  static getBusinessSearchQueryParam({
    int? perPage = 100,
    String? sortOrder = "Desc",
    String? sortField = "created_at",
    int? isPublic,
    int? stateId,
    int? cityId,
    int? isUnionShop,
    String? searchKeyWord,
  }) {
    Map<String, dynamic> params = {};

    if (perPage != null) {
      params.addAll({"perPage": perPage.toString()});
    }
    if (sortOrder != null && sortOrder.isNotEmpty) {
      params.addAll({"sortOrder": sortOrder.toString()});
    }
    if (sortField != null && sortField.isNotEmpty) {
      params.addAll({"sortField": sortField.toString()});
    }
    if (isPublic != null) {
      params.addAll({"is_public": jsonEncode(isPublic)});
    }
    if (stateId != null) {
      params.addAll({"state_id": jsonEncode(stateId)});
    }
    if (cityId != null) {
      params.addAll({"city_id": jsonEncode(cityId)});
    }
    if (isUnionShop != null) {
      params.addAll({"is_union_shop": jsonEncode(isUnionShop)});
    }
    if (searchKeyWord != null && searchKeyWord.isNotEmpty) {
      params.addAll({"searchKeyword": searchKeyWord});
    }
    return params;
  }

  ///default query params for listing/index apis
  ///
  static Map<String, dynamic> discoverApiParams = {
    "searchKeyword": "",
    "perPage": "10",
    "page": "1"
  };

  static getDiscoverQueryParams(
      {int? page, int? perPage, String? searchKeyword, String? pageType, bool? isGeneralSearch}) {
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

  static queryParamForNotification(
    int? page, {
    int? unread,
    int? perPage = 12,
    int? entityId,
    String? entityName,
  }) {
    Map<String, String> params = {};
    params.addAll({"page": page.toString()});
    params.addAll({"perPage": perPage.toString()});

    if (unread != null) {
      params.addAll({"unread": unread.toString()});
    }
    if (entityId != null) {
      params.addAll({"entity_id": entityId.toString()});
    }
    if (entityName != null && entityName.isNotEmpty) {
      params.addAll({"entity_name": entityName});
    }
    return params;
  }

  static getQueryParamsWithCustomPage(int pageNumber,
      {int? perPage = 12,
      String? sortingOrder = "Desc",
      String? sortField = "created_at",
      String? partyAffiliationId,
      int? isPublic,
      int? unread,
      int? isPrivate,
      LocalCompareFiltersModel? politicianFilters}) {
    Map<String, String> params = {};
    params.addAll(defaultQueryParams);
    params.update("page", (value) => pageNumber.toString());
    params.update("perPage", (value) => perPage.toString());
    params.update("sortField", (value) => sortField.toString());
    params.update("sortField", (value) => sortField.toString());
    if (isPrivate != null) {
      params.addAll({"is_private": isPrivate.toString()});
    }
    if (partyAffiliationId != null) {
      params.addAll({"party_affiliation_id": partyAffiliationId.toString()});
    }
    if (unread != null) {
      params.addAll({"unread": unread.toString()});
    }
    if (politicianFilters != null) {
      if (politicianFilters.searchKeyword?.isNotEmpty ?? false) {
        params.addAll({"searchKeyword": politicianFilters.searchKeyword!});
      }
      if (politicianFilters.stateId != null) {
        params.addAll({"state_id": politicianFilters.stateId.toString()});
      }
      if (politicianFilters.positionId != null) {
        params.addAll({"position_id": politicianFilters.positionId.toString()});
      }
      if (politicianFilters.partyId != null) {
        params.addAll({"party_id": politicianFilters.partyId.toString()});
      }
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

  ///
  getCommentsQueryParams(int? page) {
    Map<String, String> params = {};
    params.addAll(defaultQueryParams);
    if (page != null) {
      params.update("page", (value) => page.toString());
    }
    return params;
  }

  ///get post or comments likes listing query params
  ///
  ///
  getPostCommentsLikesQueryParams(
    int typeId, {
    int? page,
    int? perPage = 15,
    String? type = "Post",
  }) {
    Map<String, String> params = {};
    params.addAll(defaultQueryParams);
    params.addAll({"type_id": typeId.toString()});
    if (page != null) {
      params.update("page", (value) => page.toString());
    }
    if (page != null) {
      params.update("page", (value) => page.toString());
    }
    if (perPage != null) {
      params.update("perPage", (value) => perPage.toString());
    }
    if (type != null) {
      params.addAll({"type": type});
    }
    return params;
  }

  ///events listing query params
  ///
  getEventsQueryParams(
    int? userId, {
    int? page,
    int? perPage = 15,
    int? isPublic,
    int isGoing = 0,
  }) {
    Map<String, String> params = {};
    params.addAll(defaultQueryParams);
    if (userId != null) {
      params.addAll({"user_id": userId.toString()});
    }
    if (page != null) {
      params.update("page", (value) => page.toString());
    }
    if (isGoing == 0) {
      if (isPublic == 1) {
        params.addAll({"is_public": "1"});
      } else {
        params.addAll({"is_private": "1"});
      }
    }

    if (perPage != null) {
      params.update("perPage", (value) => perPage.toString());
    }
    if (isGoing == 1) {
      params.addAll({"is_going": isGoing.toString()});
    }
    return params;
  }

  ///get type request
  ///
  Future<dynamic> get(String apiName, Uri uri, Map<String, String>? header) async {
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
          return jsonDecode(response.body);
        } else if (jsonDecode(response.body)['message'] != null) {
          return {
            "status": {
              "success": false,
              "message": jsonDecode(response.body)['message']
                      .toString()
                      .toLowerCase()
                      .contains("no query results")
                  ? AppTexts.noResultsFound
                  : jsonDecode(response.body)['message']
            }
          };
        } else {
          return null;
        }
      } catch (e) {
        if (e.toString().contains("Failed host lookup")) {
          if (Get.currentRoute == routeNoInternet) {
          } else {
            // Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          }
          return null;
        }
      }
    } else {
      return null;
    }
  }

  ///put type request
  ///
  Future<dynamic> put(
      String apiName, Uri uri, Map<String, String>? header, Map<String, dynamic>? body) async {
    bool internetAvailable = await internetAvailabilityCheck(false);

    if (internetAvailable) {
      try {
        log("body data => ${body.toString()}");
        http.Response response =
            await http.put(uri, headers: header ?? defaultHeader, body: jsonEncode(body));
        log("API => Put => Link => ${uri.toString()}");
        log("API => Put => data => ${response.body}");
        bool responseGood = await responseIsGoodCheck(apiName, response);
        if (responseGood) {
          return jsonDecode(response.body);
        } else if (jsonDecode(response.body)['message'] != null) {
          return {
            "status": {"success": false, "message": jsonDecode(response.body)['message']}
          };
        } else {
          return null;
        }
      } catch (e) {
        log("exception in putt => ${e.toString()}");
        if (e.toString().contains("Failed host lookup")) {
          if (Get.currentRoute == routeNoInternet) {
          } else {
            //  Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          }
          return null;
        }
      }
    } else {
      return null;
    }
  }

  ///path type request
  ///
  Future<dynamic> patch(
      String apiName, Uri uri, Map<String, String>? header, Map<String, dynamic>? body) async {
    bool internetAvailable = await internetAvailabilityCheck(false);

    if (internetAvailable) {
      try {
        log("body data => ${body.toString()}");
        http.Response response =
            await http.patch(uri, headers: header ?? defaultHeader, body: jsonEncode(body));
        log("API => Put => Link => ${uri.toString()}");
        log("API => Put => data => ${response.body}");
        bool responseGood = await responseIsGoodCheck(apiName, response);
        if (responseGood) {
          return jsonDecode(response.body);
        } else if (jsonDecode(response.body)['message'] != null) {
          return {
            "status": {"success": false, "message": jsonDecode(response.body)['message']}
          };
        } else {
          return null;
        }
      } catch (e) {
        log("exception in putt => ${e.toString()}");
        if (e.toString().contains("Failed host lookup")) {
          if (Get.currentRoute == routeNoInternet) {
          } else {
            // Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          }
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
            "status": {"success": false, "message": jsonDecode(responseData.body)['message']}
          };
        } else {
          return null;
        }
      } catch (e) {
        if (e.toString().contains("Failed host lookup")) {
          if (Get.currentRoute == routeNoInternet) {
          } else {
            //Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          }
          return null;
        } else {
          log("Exception -> $apiName -> $e");
          return null;
        }
      }
    } else {
      if (Get.currentRoute == routeNoInternet) {
      } else {
        //Util.showErrorSnackBar(AppTexts.internetNotAvailable);
      }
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
            "status": {"success": false, "message": jsonDecode(response.body)['message']}
          };
        } else {
          return null;
        }
      } catch (e) {
        log("exception in delete => ${e.toString()}");
        if (e.toString().contains("Failed host lookup")) {
          if (Get.currentRoute == routeNoInternet) {
          } else {
            // Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          }
          return null;
        }
      }
    } else {
      return null;
    }
  }

  Future<dynamic> profileBannerImageUpload(Uri uri, Map<String, String>? header, File? profileImage,
      File? bannerImage, Map<String, String>? fieldsData) async {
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
          if (Get.currentRoute == routeNoInternet) {
          } else {
            //Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          }
          return null;
        }
      }
    } else {
      return null;
    }
  }

  Future<dynamic> createPostMultiPartRequest(Uri uri, Map<String, String>? header, List<File> files,
      Map<String, String>? fieldsData) async {
    bool internetAvailable = await internetAvailabilityCheck(false);
    if (internetAvailable) {
      log("request url => $uri");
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
          print(" Fields");
          print(request.fields);
        }
        log("media here");
        http.StreamedResponse streamedResponse = await request.send();
        var response = await http.Response.fromStream(streamedResponse);
        if (kDebugMode) {
          print(response.body);
          print("stat_code ${response.statusCode}");
        }
        return jsonDecode(response.body);
      } catch (e) {
        Util.dismiss();
        log("Exception in create post repo${e.toString()}");
        if (e.toString().contains("Failed host lookup")) {
          if (Get.currentRoute == routeNoInternet) {
          } else {
            //Util.showErrorSnackBar(AppTexts.internetNotAvailable);
          }
          return null;
        }
      }
    } else {
      return null;
    }
  }

  ///function to check the response validation
  ///
  Future<bool> responseIsGoodCheck(String apiName, http.Response response) async {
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
      log("${response.body}.");
      return true;
    } else if (response.statusCode == 403) {
      log("********* Response 403 *********");
      log(apiName);
      log("${response.body}.");
      return true;
    } else if (response.statusCode == 200 || response.statusCode == 201) {
      log("********* Response Is Good *********");
      log(apiName);
      log("${response.body}.");
      return true;
    } else if (response.statusCode == 401 ||
        (jsonDecode(response.body) != null &&
            GeneralResponseModel.fromJson(jsonDecode(response.body)).status?.code == "401")) {
      log("********* Response 401 *********");
      log(apiName);
      log("${response.body}.");
      if (Get.routing.current != routeSplash && Get.routing.current != routeOnBoarding) {
        await Get.find<UserController>().logoutLocally();
        Get.offAllNamed(routeSplash);
        return false;
      } else {
        return true;
      }
    } else if (response.statusCode == 200 || response.statusCode == 201) {
      log("********* Response Is Good *********");
      log(apiName);
      log("${response.body}.");
      return true;
    } else if (response.statusCode == 202) {
      log("********* Response 202 *********");
      log(apiName);
      log("${response.body}.");
      return true;
    } else {
      log("********* Response ${response.statusCode} UnConfigure *********");
      log(apiName);
      log("${response.body}.");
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
      if (Get.currentRoute == routeNoInternet) {
      } else {
        //Util.showErrorSnackBar(AppTexts.internetNotAvailable);
        Get.toNamed(routeNoInternet);
      }
      if (fromInternetCheckScreen == false) {
        ///TODO of go to internet not available route
      }
      return false;
    }
  }
}
