import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/discover/discover_main_model.dart';
import 'package:select_elect/model/global/discover/discover_party_model.dart';
import 'package:select_elect/model/global/discover/discover_politician.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/repositories/discover_repository.dart';
import 'package:select_elect/utils/util.dart';

import 'common_api_controller.dart';

class DiscoverSearchController extends GetxController implements GetxService {
  TextEditingController searchController = TextEditingController();
  bool showSearchSuggestions = false;
  Rx<FocusNode> focusNodes = FocusNode().obs;

  ///scroll controllers for suggested listings
  ///
  ScrollController suggestedPoliticiansScrollController = ScrollController(),
      suggestedPartiesScrollController = ScrollController(),
      suggestedOrganizationsScrollController = ScrollController(),
      suggestedVendorsScrollController = ScrollController(),
      suggestedIssuesScrollController = ScrollController(),
      suggestedUsersScrollController = ScrollController();

  DiscoverMainModel? discoverMainModel;
  DiscoverMainModel? discoverSearchModel;

  ///see all listing models for discover section
  ///
  List<DiscoverPolitician>? suggestedPoliticiansListing;
  List<DiscoverPartyModel>? suggestedPartiesListing,
      suggestedOrganizationsListing,
      suggestedVendorsListing;
  List<UserGlobal>? suggestedUsersListing;

  ///pagination models
  ///
  GlobalPaginationModel suggestedPoliticiansPagination =
          GlobalPaginationModel(),
      suggestedPartiesPagination = GlobalPaginationModel(),
      suggestedOrganizationsPagination = GlobalPaginationModel(),
      suggestedVendorsPagination = GlobalPaginationModel(),
      suggestedIssuesPagination = GlobalPaginationModel(),
      suggestedUsersPagination = GlobalPaginationModel();

  @override
  void onInit() {
    getDiscoverMainData();
    log("in it");
    addListenerToSuggestedPoliticiansScrollController();
    addListenerToSuggestedPartiesScrollController();
    addListenerToSuggestedOrganizationsScrollController();
    addListenerToSuggestedVendorsScrollController();
    addListenerToSuggestedUsersScrollController();
    super.onInit();
  }

  updateShowSearchSuggestion(bool value) {
    showSearchSuggestions = value;
    update();
  }

  ///function  to move to politician's details screen
  ///
  goToPoliticiansDetailsScreen(int id, int pageId) {
    Get.put(PoliticianController(isPrivateView: false.obs));
    Get.find<PoliticianController>().politicianDetail = null;
    Get.find<PoliticianController>().update();
    Get.find<PoliticianController>().currentPoliticianId.value = id;
    Get.find<PoliticianController>().currentPageId.value = pageId;
    Get.find<PoliticianController>().getPoliticianDetailRequest(id);
    Get.toNamed(routeHomePoliticianProfile, arguments: false);
  }

  ///function  to move to party's details screen
  ///
  goToPartyDetailsScreen(int id, int pageId) {
    Get.put(PartyController(isParty: true.obs));
    Get.find<PartyController>().partyDetail = null;
    Get.find<PartyController>().update();
    Get.find<PartyController>().selectedPartyId.value = id;
    Get.find<PartyController>().currentPageId.value = pageId;
    Get.find<PartyController>().getPartyDetailRequest(id);
    Get.toNamed(routeViewPartyScreen, arguments: false);
  }

  ///function  to move to organization's details screen
  ///
  goToOrganizationDetailsScreen(int id, int pageId) {
    Get.put(PartyController(isParty: false.obs));
    Get.find<PartyController>().partyDetail = null;
    Get.find<PartyController>().update();
    Get.find<PartyController>().selectedPartyId.value = id;
    Get.find<PartyController>().currentPageId.value = pageId;
    Get.find<PartyController>().getOrganizationDetailRequest(id);
    Get.toNamed(routeViewPartyScreen, arguments: false);
  }

  ///function  to move to vendor's details screen
  ///
  goToVendorDetailsScreen(int id, int pageId) {
    Get.put(VendorController());
    Get.find<VendorController>().vendorOrBusinessDetail = null;
    Get.find<VendorController>().update();
    Get.find<VendorController>().currentVendorId?.value = id;
    Get.find<VendorController>().currentPageId?.value = pageId;
    Get.find<VendorController>().getVendorOrBusinessDetailRequest(id);
    Get.toNamed(routeViewVendor, arguments: false);
  }

  ///function  to move to vendor's details screen
  ///
  goToUserDetailsScreen(UserGlobal userGlobal) {
    Get.put(ProfileViewController());
    Get.find<ProfileViewController>().userGlobal.value = userGlobal;
    Get.find<ProfileViewController>().isPublicView.value = true;
    Get.find<ProfileViewController>().update();
    Get.toNamed(routesUserProfile, arguments: false);
  }

  followUnFollowOnTap(int? isFollowed, String followableType, int followableId,
      int followerableId, String followerableType,
      {String? from = "Discover Main", String? pageType = "Politician"}) {
    if (isFollowed == 1) {
      unFollowOnTap(
          followableType, followableId, followerableType, followerableId,
          from: from, pageType: pageType);
    } else {
      followOnTap(
          followableType, followableId, followerableType, followerableId,
          from: from, pageType: pageType);
    }
  }

  /// follow on tap
  ///
  followOnTap(String followableType, int followableId, String followerableType,
      int followerableId,
      {String? from = "Discover Main", String? pageType = "Politician"}) async {
    GeneralResponseModel? generalResponseModel =
        await Get.find<CommonApiController>()
            .followRequest(followableType, followableId, followerableId);
    log("after api hit");
    try {
      log("in try");
      if (generalResponseModel?.status?.success == true) {
        log("in success");
        if (from?.toLowerCase() == "discover main") {
          log("in discover main");
          if (pageType == PageTypeEnums.Politician.name) {
            for (DiscoverPolitician discoverPolitician
                in (discoverMainModel?.suggestedPoliticians ?? [])) {
              DiscoverPolitician politician = discoverPolitician;
              if (discoverPolitician.politicianDetails?.id == followableId) {
                int? followers = int.parse(
                    politician.page?.followersCount?.toString() ?? "0");
                followers += 1;
                politician.page?.isFollowed = 1;
                politician.page?.followersCount = followers;
                int? index = discoverMainModel?.suggestedPoliticians
                    ?.indexWhere((element) =>
                        element.politicianDetails?.id == followableId);
                if (index != null) {
                  log("in index");
                  discoverMainModel?.suggestedPoliticians?.removeAt(index);
                  discoverMainModel?.suggestedPoliticians
                      ?.insert(index, politician);
                }
              }
            }
            update();
          } else if (pageType == PageTypeEnums.User.name) {
            log("in user section");
            for (UserGlobal userGlobal
                in (discoverMainModel?.suggestedUsers ?? [])) {
              if (userGlobal.id == followableId) {
                int? index = discoverMainModel?.suggestedUsers
                    ?.indexWhere((element) => element.id == followableId);
                if (index != null) {
                  log("in user index");
                  int followers = int.parse(discoverMainModel!
                          .suggestedUsers![index].followersCount
                          ?.toString() ??
                      "0");
                  followers += 1;
                  discoverMainModel?.suggestedUsers?[index].isFollowed = 1;
                  discoverMainModel?.suggestedUsers?[index].followersCount =
                      followers;
                }
              }
            }
            update();
          }
        }
      }
    } catch (e) {
      log("exception in follow => ${e.toString()}");
    }
  }

  /// follow on tap
  ///
  unFollowOnTap(String followableType, int followableId,
      String followerableType, int followerableId,
      {String? from = "Discover Main", String? pageType = "Politician"}) async {
    GeneralResponseModel? generalResponseModel =
        await Get.find<CommonApiController>()
            .unfollowRequest(followableType, followableId, followerableId);
    try {
      if (generalResponseModel?.status?.success == true) {
        if (from?.toLowerCase() == "discover main") {
          if (pageType == PageTypeEnums.Politician.name) {
            for (DiscoverPolitician discoverPolitician
                in (discoverMainModel?.suggestedPoliticians ?? [])) {
              DiscoverPolitician politician = discoverPolitician;
              if (discoverPolitician.politicianDetails?.id == followableId) {
                politician.page?.isFollowed = 0;
                int? followers = int.parse(
                    politician.page?.followersCount?.toString() ?? "0");
                followers -= 1;
                politician.page?.followersCount = followers;
                int? index = discoverMainModel?.suggestedPoliticians
                    ?.indexWhere((element) =>
                        element.politicianDetails?.id == followableId);
                if (index != null) {
                  discoverMainModel?.suggestedPoliticians?.removeAt(index);
                  discoverMainModel?.suggestedPoliticians
                      ?.insert(index, politician);
                }
              }
            }
            update();
          } else if (pageType == PageTypeEnums.User.name) {
            for (UserGlobal userGlobal
                in (discoverMainModel?.suggestedUsers ?? [])) {
              UserGlobal? user = userGlobal;
              if (userGlobal.id == followableId) {
                int? index = discoverMainModel?.suggestedUsers
                    ?.indexWhere((element) => element.id == followableId);
                if (index != null) {
                  discoverMainModel?.suggestedUsers?[index].isFollowed = 0;
                  int followers = user.followersCount ?? 0;
                  followers -= 1;
                  discoverMainModel?.suggestedUsers?[index].followersCount =
                      followers;
                }
              }
            }
            update();
          }
        }
      }
    } catch (e) {
      log("exception in unfollow decrement ${e.toString()}");
    }
  }

  ///scroll controllers listeners
  ///
  ///
  /// function to add listener to suggested politicians scroll controller
  addListenerToSuggestedPoliticiansScrollController() {
    suggestedPoliticiansScrollController.addListener(() {
      if (suggestedPoliticiansScrollController.position.maxScrollExtent ==
          suggestedPoliticiansScrollController.position.pixels) {
        if ((suggestedPoliticiansPagination.currentPage ?? 0) <
            (suggestedPoliticiansPagination.lastPage ?? 0)) {
          getSuggestedSeeAllListing(
              updatePage: true, pageType: PageTypeEnums.Politician.name);
        }
      }
    });
  }

  /// function to add listener to suggested parties scroll controller
  ///
  addListenerToSuggestedPartiesScrollController() {
    suggestedPartiesScrollController.addListener(() {
      if (suggestedPartiesScrollController.hasClients) {
        if (suggestedPartiesScrollController.position.maxScrollExtent ==
            suggestedPartiesScrollController.position.pixels) {
          if ((suggestedPartiesPagination.currentPage ?? 0) <
              (suggestedPartiesPagination.lastPage ?? 0)) {
            getSuggestedSeeAllListing(
                updatePage: true,
                pageType:
                    PageTypeEnums.Political_Party.name.replaceAll("_", " "));
          }
        }
      }
    });
  }

  /// function to add listener to suggested parties scroll controller
  ///
  addListenerToSuggestedOrganizationsScrollController() {
    suggestedOrganizationsScrollController.addListener(() {
      if (suggestedOrganizationsScrollController.hasClients) {
        if (suggestedOrganizationsScrollController.position.pixels ==
            suggestedOrganizationsScrollController.position.maxScrollExtent) {
          if ((suggestedOrganizationsPagination.currentPage ?? 0) <
              (suggestedOrganizationsPagination.lastPage ?? 0)) {
            getSuggestedSeeAllListing(
                updatePage: true, pageType: PageTypeEnums.Organization.name);
          }
        }
      }
    });
  }

  /// function to add listener to suggested parties scroll controller
  /// business and vendor are same mean these are
  /// only two names of the same thing
  addListenerToSuggestedVendorsScrollController() {
    suggestedVendorsScrollController.addListener(() {
      if (suggestedVendorsScrollController.hasClients) {
        if (suggestedVendorsScrollController.position.pixels ==
            suggestedVendorsScrollController.position.maxScrollExtent) {
          if ((suggestedVendorsPagination.currentPage ?? 0) <
              (suggestedVendorsPagination.lastPage ?? 0)) {
            getSuggestedSeeAllListing(
                updatePage: true, pageType: PageTypeEnums.Vendor.name);
          }
        }
      }
    });
  }

  /// function to add listener to suggested parties scroll controller
  /// business and vendor are same mean these are
  /// only two names of the same thing
  addListenerToSuggestedUsersScrollController() {
    suggestedUsersScrollController.addListener(() {
      if (suggestedUsersScrollController.hasClients) {
        if (suggestedUsersScrollController.position.pixels ==
            suggestedUsersScrollController.position.maxScrollExtent) {
          if ((suggestedUsersPagination.currentPage ?? 0) <
              (suggestedUsersPagination.lastPage ?? 0)) {
            getSuggestedSeeAllListing(
                updatePage: true, pageType: PageTypeEnums.User.name);
          }
        }
      }
    });
  }

  ///API request to get suggested
  ///politicians listing
  getDiscoverMainData({String? searchText}) async {
    try {
      GeneralResponseModel? generalResponseModel = await DiscoverRepository()
          .getDiscoverData(
              ApiHelper.getDiscoverQueryParams(searchKeyword: searchText));
      if (generalResponseModel?.status?.success == true &&
          generalResponseModel?.data != null &&
          (generalResponseModel?.data.isNotEmpty ?? false)) {
        if (searchText?.isNotEmpty ?? false) {
          discoverSearchModel =
              DiscoverMainModel.fromJson(generalResponseModel?.data);
        } else {
          discoverMainModel =
              DiscoverMainModel.fromJson(generalResponseModel?.data);
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        // Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get discover data => ${e.toString()}");
    }
    discoverMainModel?.suggestedPoliticians ??= [];
    update();
  }

  ///API request to get suggested
  ///listing of pages according the types listing
  getSuggestedSeeAllListing(
      {bool updatePage = false, String? pageType = "Politician"}) async {
    GeneralResponseModel? generalResponseModel;
    if (updatePage == true) {
      if (pageType == PageTypeEnums.Politician.name) {
        generalResponseModel = await DiscoverRepository().getDiscoverData(
            ApiHelper.getDiscoverQueryParams(
                pageType: pageType,
                page: suggestedPoliticiansPagination.currentPage! + 1));
      } else if (pageType ==
          PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
        log(suggestedPartiesPagination.currentPage.toString());
        generalResponseModel = await DiscoverRepository().getDiscoverData(
            ApiHelper.getDiscoverQueryParams(
                pageType: pageType,
                page: suggestedPartiesPagination.currentPage! + 1));
      } else if (pageType == PageTypeEnums.Organization.name) {
        generalResponseModel = await DiscoverRepository().getDiscoverData(
            ApiHelper.getDiscoverQueryParams(
                pageType: pageType,
                page: suggestedOrganizationsPagination.currentPage! + 1));
      } else if (pageType == PageTypeEnums.Vendor.name) {
        generalResponseModel = await DiscoverRepository().getDiscoverData(
            ApiHelper.getDiscoverQueryParams(
                pageType: pageType,
                page: suggestedVendorsPagination.currentPage! + 1));
      } else if (pageType == PageTypeEnums.User.name) {
        generalResponseModel = await DiscoverRepository().getDiscoverData(
            ApiHelper.getDiscoverQueryParams(
                pageType: pageType,
                page: suggestedUsersPagination.currentPage! + 1));
      }
    } else {
      generalResponseModel = await DiscoverRepository()
          .getDiscoverData(ApiHelper.getDiscoverQueryParams(
        pageType: pageType,
      ));
    }
    try {
      if (generalResponseModel?.status?.success == true) {
        if (pageType == PageTypeEnums.Politician.name) {
          if (updatePage) {
            suggestedPoliticiansListing ??= [];
            suggestedPoliticiansListing!.addAll(List<DiscoverPolitician>.from(
                generalResponseModel?.data
                    .map((e) => DiscoverPolitician.fromJson(e))).toList());
          } else {
            suggestedPoliticiansListing = List<DiscoverPolitician>.from(
                generalResponseModel?.data
                    .map((e) => DiscoverPolitician.fromJson(e))).toList();
          }
          suggestedPoliticiansPagination =
              generalResponseModel?.globalPaginationModel ??
                  GlobalPaginationModel();
        } else if (pageType ==
            PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
          if (updatePage) {
            suggestedPartiesListing ??= [];
            suggestedPartiesListing!.addAll(List<DiscoverPartyModel>.from(
                generalResponseModel?.data
                    .map((e) => DiscoverPartyModel.fromJson(e))).toList());
          } else {
            suggestedPartiesListing = List<DiscoverPartyModel>.from(
                generalResponseModel?.data
                    .map((e) => DiscoverPartyModel.fromJson(e))).toList();
          }
          suggestedPartiesPagination =
              generalResponseModel?.globalPaginationModel ??
                  GlobalPaginationModel();
        } else if (pageType == PageTypeEnums.Organization.name) {
          if (updatePage) {
            suggestedOrganizationsListing ??= [];
            suggestedOrganizationsListing!.addAll(List<DiscoverPartyModel>.from(
                generalResponseModel?.data
                    .map((e) => DiscoverPartyModel.fromJson(e))).toList());
          } else {
            suggestedOrganizationsListing = List<DiscoverPartyModel>.from(
                generalResponseModel?.data
                    .map((e) => DiscoverPartyModel.fromJson(e))).toList();
          }
          suggestedOrganizationsPagination =
              generalResponseModel?.globalPaginationModel ??
                  GlobalPaginationModel();
        } else if (pageType == PageTypeEnums.Vendor.name) {
          if (updatePage) {
            suggestedVendorsListing ??= [];
            suggestedVendorsListing!.addAll(List<DiscoverPartyModel>.from(
                generalResponseModel?.data
                    .map((e) => DiscoverPartyModel.fromJson(e))).toList());
          } else {
            suggestedVendorsListing = List<DiscoverPartyModel>.from(
                generalResponseModel?.data
                    .map((e) => DiscoverPartyModel.fromJson(e))).toList();
          }
          suggestedVendorsPagination =
              generalResponseModel?.globalPaginationModel ??
                  GlobalPaginationModel();
        } else if (pageType == PageTypeEnums.User.name) {
          if (updatePage) {
            suggestedUsersListing ??= [];
            suggestedUsersListing!.addAll(List<UserGlobal>.from(
                generalResponseModel?.data
                    .map((e) => UserGlobal.fromJson(e))).toList());
          } else {
            suggestedUsersListing = List<UserGlobal>.from(generalResponseModel
                ?.data
                .map((e) => UserGlobal.fromJson(e))).toList();
          }
          suggestedUsersPagination =
              generalResponseModel?.globalPaginationModel ??
                  GlobalPaginationModel();
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get suggested politicians => ${e.toString()}");
    }
    suggestedPoliticiansListing ??= [];
    suggestedPartiesListing ??= [];
    suggestedOrganizationsListing ??= [];
    suggestedVendorsListing ??= [];
    suggestedUsersListing ??= [];
    update();
  }

  ///to get suggested parties listing API request whom user can follow or
  ///see their details
  ///
  getSuggestedPartiesRequest({bool? updatePage = false}) async {
    // try {
    //   if (updatePage == true) {
    //     suggestedPartiesPagination.currentPage =
    //         suggestedPartiesPagination.currentPage! + 1;
    //   }
    //   GeneralResponseModel? generalResponseModel = await PartyRepository()
    //       .getMyPartiesRepo(
    //           queryParams: ApiHelper.getQueryParamsWithCustomPage(
    //               suggestedPartiesPagination.currentPage!,
    //               isPublic: 1));
    //   if (generalResponseModel?.status?.success == true) {
    //     if (suggestedPartiesPagination.currentPage == 1) {
    //       suggestedParties = List<DiscoverPartyModel>.from(generalResponseModel
    //           ?.data
    //           .map((e) => DiscoverPartyModel.fromJson(e))).toList();
    //     } else {
    //       suggestedParties ??= [];
    //       suggestedParties!.addAll(List<DiscoverPartyModel>.from(
    //           generalResponseModel?.data
    //               .map((e) => DiscoverPartyModel.fromJson(e))).toList());
    //     }
    //     suggestedPartiesPagination =
    //         generalResponseModel!.globalPaginationModel!;
    //   } else if (generalResponseModel?.status?.success == false &&
    //       generalResponseModel?.status?.message != null) {
    //     Util.showToast(generalResponseModel!.status!.message!);
    //   } else {
    //     Util.showToast(AppTexts.errorTryAGainLater);
    //   }
    // } catch (e) {
    //   log("Exception in get suggested parties listing => ${e.toString()}");
    // }
    // suggestedParties ??= [];
    // update();
  }

  ///API function to get suggestedOrganizations whom user can follow or
  ///see their details
  ///
  getSuggestedOrganizationsRequest({bool updatePage = false}) async {
    // try {
    //   if (updatePage == true) {
    //     suggestedOrganizationsPagination.currentPage =
    //         suggestedOrganizationsPagination.currentPage! + 1;
    //   }
    //   GeneralResponseModel? generalResponseModel =
    //       await OrganizationRepository().getMyOrganizationsRepo(
    //           queryParams: ApiHelper.getQueryParamsWithCustomPage(
    //               suggestedOrganizationsPagination.currentPage!));
    //   if (generalResponseModel?.status?.success == true) {
    //     if (suggestedOrganizationsPagination.currentPage == 1) {
    //       suggestedOrganizations = List<DiscoverPartyModel>.from(
    //           generalResponseModel?.data
    //               .map((e) => DiscoverPartyModel.fromJson(e))).toList();
    //     } else {
    //       suggestedOrganizations ??= [];
    //       suggestedOrganizations!.addAll(List<DiscoverPartyModel>.from(
    //           generalResponseModel?.data
    //               .map((e) => DiscoverPartyModel.fromJson(e))).toList());
    //     }
    //     suggestedOrganizationsPagination =
    //         generalResponseModel!.globalPaginationModel!;
    //     update();
    //   } else if (generalResponseModel?.status?.success == false &&
    //       generalResponseModel?.status?.message != null) {
    //     Util.showToast(generalResponseModel!.status!.message!);
    //   } else {
    //     Util.showToast(AppTexts.errorTryAGainLater);
    //   }
    // } catch (e) {
    //   log("Exception in get suggested organizations => ${e.toString()}");
    // }
    // suggestedOrganizations ??= [];
    // update();
  }

  ///API function to get list of suggested vendors whom user can follow or
  ///see their details
  getSuggestedVendorsRequest({bool updatePage = false}) async {
    // try {
    //   if (updatePage == true) {
    //     suggestedVendorsPagination.currentPage =
    //         suggestedVendorsPagination.currentPage! + 1;
    //   }
    //   GeneralResponseModel? generalResponseModel = await VendorRepository()
    //       .getMyVendorsRepo(
    //           queryParams: ApiHelper.getQueryParamsWithCustomPage(
    //               suggestedVendorsPagination.currentPage!,
    //               isPublic: 1));
    //   if (generalResponseModel?.status?.success == true) {
    //     if (suggestedVendorsPagination.currentPage != 1) {
    //       suggestedVendors?.addAll(List<DiscoverPartyModel>.from(
    //           generalResponseModel?.data
    //               .map((e) => DiscoverPartyModel.fromJson(e))).toList());
    //     } else {
    //       suggestedVendors = List<DiscoverPartyModel>.from(generalResponseModel
    //           ?.data
    //           .map((e) => DiscoverPartyModel.fromJson(e))).toList();
    //     }
    //     if (generalResponseModel?.globalPaginationModel != null) {
    //       suggestedVendorsPagination =
    //           generalResponseModel!.globalPaginationModel!;
    //     }
    //     update();
    //   } else if (generalResponseModel?.status?.success == false &&
    //       generalResponseModel?.status?.message != null) {
    //     Util.showToast(generalResponseModel!.status!.message!);
    //   } else {
    //     Util.showToast(AppTexts.errorTryAGainLater);
    //   }
    // } catch (e) {
    //   log("exception in get suggested vendors => ${e.toString()}");
    // }
    // suggestedVendors ??= [];
    // update();
  }
}
