import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/repositories/organization_repository.dart';
import 'package:select_elect/repositories/party_repository.dart';
import 'package:select_elect/repositories/politician_repository.dart';
import 'package:select_elect/repositories/vendor_repository.dart';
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

  List<GlobalPoliticianModel>? suggestedPoliticians;
  List<GlobalVendorModel>? suggestedVendors,
      suggestedParties,
      suggestedOrganizations,
      suggestedIssues;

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

  ///scroll controllers listeners
  ///
  ///
  /// function to add listener to suggested politicians scroll controller
  addListenerToSuggestedPoliticiansScrollController() {
    suggestedPoliticiansScrollController.addListener(() {
      if (suggestedPoliticiansScrollController.hasClients) {
        if (suggestedPoliticiansScrollController.position.pixels ==
            suggestedPoliticiansScrollController.position.maxScrollExtent) {
          getSuggestedPoliticiansRequest(updatePage: true);
        }
      }
    });
  }

  /// function to add listener to suggested parties scroll controller
  ///
  addListenerToSuggestedPartiesScrollController() {
    suggestedPartiesScrollController.addListener(() {
      if (suggestedPartiesScrollController.hasClients) {
        if (suggestedPartiesScrollController.position.pixels ==
            suggestedPartiesScrollController.position.maxScrollExtent) {
          getSuggestedPartiesRequest(updatePage: true);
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
          getSuggestedOrganizationsRequest(updatePage: true);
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
          getSuggestedVendorsRequest(updatePage: true);
        }
      }
    });
  }

  ///API request to get suggested
  ///politicians listing
  getSuggestedPoliticiansRequest({bool updatePage = false}) async {
    try {
      if (updatePage == true &&
          suggestedPoliticiansPagination.currentPage! <
              suggestedPoliticiansPagination.lastPage!) {
        suggestedPoliticiansPagination.currentPage =
            suggestedPoliticiansPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel = await PoliticianRepository()
          .getPoliticiansRepo(
              queryParams: ApiHelper.getQueryParamsWithCustomPage(
                  suggestedPoliticiansPagination.currentPage!,
                  perPage: 15,
                  isPublic: 1));
      if (generalResponseModel?.status?.success == true) {
        if (suggestedPoliticiansPagination.currentPage == 1) {
          suggestedPoliticians = List<GlobalPoliticianModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalPoliticianModel.fromJson(e))).toList();
        } else {
          suggestedPoliticians ??= [];
          suggestedPoliticians!.addAll(List<GlobalPoliticianModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalPoliticianModel.fromJson(e))).toList());
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          suggestedPoliticiansPagination =
              generalResponseModel!.globalPaginationModel!;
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
    suggestedPoliticians ??= [];
    update();
  }

  ///to get suggested parties listing API request whom user can follow or
  ///see their details
  ///
  getSuggestedPartiesRequest({bool? updatePage = false}) async {
    try {
      if (updatePage == true) {
        suggestedPartiesPagination.currentPage =
            suggestedPartiesPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel = await PartyRepository()
          .getMyPartiesRepo(
              queryParams: ApiHelper.getQueryParamsWithCustomPage(
                  suggestedPartiesPagination.currentPage!,
                  isPublic: 1));
      if (generalResponseModel?.status?.success == true) {
        if (suggestedPartiesPagination.currentPage == 1) {
          suggestedParties = List<GlobalVendorModel>.from(generalResponseModel
              ?.data
              .map((e) => GlobalVendorModel.fromJson(e))).toList();
        } else {
          suggestedParties ??= [];
          suggestedParties!.addAll(List<GlobalVendorModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalVendorModel.fromJson(e))).toList());
        }
        suggestedPartiesPagination =
            generalResponseModel!.globalPaginationModel!;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("Exception in get suggested parties listing => ${e.toString()}");
    }
    suggestedParties ??= [];
    update();
  }

  ///API function to get suggestedOrganizations whom user can follow or
  ///see their details
  ///
  getSuggestedOrganizationsRequest({bool updatePage = false}) async {
    try {
      if (updatePage == true) {
        suggestedOrganizationsPagination.currentPage =
            suggestedOrganizationsPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel =
          await OrganizationRepository().getMyOrganizationsRepo(
              queryParams: ApiHelper.getQueryParamsWithCustomPage(
                  suggestedOrganizationsPagination.currentPage!));
      if (generalResponseModel?.status?.success == true) {
        if (suggestedOrganizationsPagination.currentPage == 1) {
          suggestedOrganizations = List<GlobalVendorModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalVendorModel.fromJson(e))).toList();
        } else {
          suggestedOrganizations ??= [];
          suggestedOrganizations!.addAll(List<GlobalVendorModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalVendorModel.fromJson(e))).toList());
        }
        suggestedOrganizationsPagination =
            generalResponseModel!.globalPaginationModel!;
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("Exception in get suggested organizations => ${e.toString()}");
    }
    suggestedOrganizations ??= [];
    update();
  }

  ///API function to get list of suggested vendors whom user can follow or
  ///see their details
  getSuggestedVendorsRequest({bool updatePage = false}) async {
    try {
      if (updatePage == true) {
        suggestedVendorsPagination.currentPage =
            suggestedVendorsPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel = await VendorRepository()
          .getMyVendorsRepo(
              queryParams: ApiHelper.getQueryParamsWithCustomPage(
                  suggestedVendorsPagination.currentPage!,
                  isPublic: 1));
      if (generalResponseModel?.status?.success == true) {
        if (suggestedVendorsPagination.currentPage != 1) {
          suggestedVendors?.addAll(List<GlobalVendorModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalVendorModel.fromJson(e))).toList());
        } else {
          suggestedVendors = List<GlobalVendorModel>.from(generalResponseModel
              ?.data
              .map((e) => GlobalVendorModel.fromJson(e))).toList();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          suggestedVendorsPagination =
              generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get suggested vendors => ${e.toString()}");
    }
    suggestedVendors ??= [];
    update();
  }
}
