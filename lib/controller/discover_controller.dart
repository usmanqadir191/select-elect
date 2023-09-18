import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/discover/discover_main_model.dart';
import 'package:select_elect/model/global/discover/discover_party_model.dart';
import 'package:select_elect/model/global/discover/discover_politician.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/repositories/discover_repository.dart';
import 'package:select_elect/utils/util.dart';

class DiscoverSearchController extends GetxController implements GetxService {
  TextEditingController searchController = TextEditingController();
  bool showSearchSuggestions = false;
  Rx<FocusNode> focusNodes = FocusNode().obs;

  ///scroll controllers for suggested listings
  ///
  ScrollController suggestedPoliticiansScrollController = ScrollController();
  ScrollController suggestedPartiesScrollController = ScrollController();
  ScrollController suggestedOrganizationsScrollController = ScrollController();
  ScrollController suggestedVendorsScrollController = ScrollController();
  ScrollController suggestedIssuesScrollController = ScrollController();

  DiscoverMainModel? discoverMainModel;
  DiscoverMainModel? discoverSearchModel;

  ///see all listing models for discover section
  ///
  List<DiscoverPolitician>? suggestedPoliticiansListing;
  List<DiscoverPartyModel>? suggestedPartiesListing,
      suggestedOrganizationsListing,
      suggestedVendorsListing,
      suggestedUsersListing;

  ///pagination models
  ///
  GlobalPaginationModel suggestedPoliticiansPagination =
          GlobalPaginationModel(),
      suggestedPartiesPagination = GlobalPaginationModel(),
      suggestedOrganizationsPagination = GlobalPaginationModel(),
      suggestedVendorsPagination = GlobalPaginationModel(),
      suggestedIssuesPagination = GlobalPaginationModel();

  @override
  void onInit() {
    getDiscoverMainData();
    log("in it");
    addListenerToSuggestedPoliticiansScrollController();
    addListenerToSuggestedPartiesScrollController();
    addListenerToSuggestedOrganizationsScrollController();
    addListenerToSuggestedVendorsScrollController();
    super.onInit();
  }

  updateShowSearchSuggestion(bool value) {
    showSearchSuggestions = value;
    update();
  }

  ///function  to move to politician's details screen
  ///
  goToPoliticiansDetailsScreen(int index) {
    Get.put(PoliticianController(isPrivateView: false.obs));
    Get.find<PoliticianController>().politicianDetail = null;
    Get.find<PoliticianController>().update();
    Get.find<PoliticianController>().currentPoliticianId.value =
        discoverMainModel!.suggestedPoliticians![index].politicianDetails!.id!;
    Get.find<PoliticianController>().currentPageId.value =
        discoverMainModel!.suggestedPoliticians![index].page!.id!;
    Get.find<PoliticianController>().getPoliticianDetailRequest(
        discoverMainModel!.suggestedPoliticians![index].politicianDetails!.id!);
    Get.toNamed(routeHomePoliticianProfile, arguments: false);
  }

  ///function  to move to party's details screen
  ///
  goToPartyDetailsScreen(int index) {
    Get.put(PartyController(isParty: true.obs));
    Get.find<PartyController>().partyDetail = null;
    Get.find<PartyController>().update();
    Get.find<PartyController>().selectedPartyId.value =
        discoverMainModel!.suggestedParties![index].details!.id!;
    Get.find<PartyController>().currentPageId.value =
        discoverMainModel!.suggestedParties![index].page!.id!;
    Get.find<PartyController>().getPartyDetailRequest(
        discoverMainModel!.suggestedParties![index].details!.id!);
    Get.toNamed(routeViewPartyScreen, arguments: false);
  }

  ///function  to move to organization's details screen
  ///
  goToOrganizationDetailsScreen(int index) {
    Get.put(PartyController(isParty: false.obs));
    Get.find<PartyController>().partyDetail = null;
    Get.find<PartyController>().update();
    Get.find<PartyController>().selectedPartyId.value =
        discoverMainModel!.suggestedOrganizations![index].details!.id!;
    Get.find<PartyController>().currentPageId.value =
        discoverMainModel!.suggestedOrganizations![index].page!.id!;
    Get.find<PartyController>().getOrganizationDetailRequest(
        discoverMainModel!.suggestedOrganizations![index].details!.id!);
    Get.toNamed(routeViewPartyScreen, arguments: false);
  }

  ///function  to move to vendor's details screen
  ///
  goToVendorDetailsScreen(int index) {
    Get.put(VendorController());
    Get.find<VendorController>().vendorOrBusinessDetail = null;
    Get.find<VendorController>().update();
    Get.find<VendorController>().currentVendorId?.value =
        discoverMainModel!.suggestedVendors![index].details!.id!;
    Get.find<VendorController>().currentPageId?.value =
        discoverMainModel!.suggestedVendors![index].page!.id!;
    Get.find<VendorController>().getVendorOrBusinessDetailRequest(
        discoverMainModel!.suggestedVendors![index].details!.id!);
    Get.toNamed(routeViewVendor, arguments: false);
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
