import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/states_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/helpers/hive_boxes.dart';
import 'package:select_elect/model/global/discover/discover_main_model.dart';
import 'package:select_elect/model/global/discover/discover_party_model.dart';
import 'package:select_elect/model/global/discover/discover_politician.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/repositories/discover_repository.dart';
import 'package:select_elect/utils/util.dart';

import 'common_api_controller.dart';

class DiscoverSearchController extends GetxController implements GetxService {
  TextEditingController searchController = TextEditingController();
  bool showSearchSuggestions = false;
  RxBool isGeneralSearch = false.obs;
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
  List<String> searchQueries = [];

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
    if (value) {
      putSearchQueryToHive(searchController.text);
    }
    update();
  }

  ///function  to move to politician's details screen
  ///
  goToPoliticiansDetailsScreen(int id, int pageId,
      {bool? removeController = true, isPublicView = true}) {
    Get.put(PoliticianController(isPrivateView: (!isPublicView).obs));
    Get.find<PoliticianController>().politicianDetail = null;
    Get.find<PoliticianController>().update();
    Get.find<PoliticianController>().currentPoliticianId.value = id;
    Get.find<PoliticianController>().currentPageId.value = pageId;
    Get.find<PoliticianController>()
        .getPoliticianDetailRequest(id, isPrivate: false);
    Get.toNamed(routeHomePoliticianProfile, arguments: !isPublicView)
        ?.then((value) {
      if (removeController!) {
        Get.delete<PoliticianController>();
      } else {
        Get.find<PoliticianController>().politicianDetail =
            Get.find<PoliticianController>().myProfileDetails;
        Get.find<PoliticianController>().timelineListing =
            Get.find<PoliticianController>().myTimelineListing;
        Get.find<PoliticianController>().timelinePagination =
            Get.find<PoliticianController>().myTimelinePagination;
        Get.find<PoliticianController>().currentPoliticianId.value =
            Get.find<PoliticianController>().myProfileDetails!.id!;
        Get.find<PoliticianController>().currentPageId.value =
            Get.find<PoliticianController>().myProfileDetails!.page!.id!;
        Get.find<PoliticianController>().update();
      }
    });
  }

  ///function  to move to party or organization details screen
  ///
  goToPartyOrOrganizationDetailsScreen(int id, int pageId,
      {bool? removeController = true, isPublicView = true, isParty = true}) {
    Get.put(PartyController(isParty: RxBool(isParty)));
    PartyController partyController = Get.find<PartyController>();
    partyController.partyDetail = null;
    partyController.isPublic.value = isPublicView;
    partyController.update();
    partyController.selectedPartyId.value = id;
    partyController.currentPageId.value = pageId;
    if (isParty!) {
      partyController.getPartyDetailRequest(id);
    } else {
      partyController.getOrganizationDetailRequest(id);
    }
    Get.toNamed(routeViewPartyScreen, arguments: !isPublicView)?.then((value) {
      if (removeController!) {
        Get.delete<PartyController>();
      } else {
        partyController.partyDetail = partyController.myPartyDetails;
        partyController.currentPageId.value =
            partyController.myPartyDetails!.page!.id!;
        partyController.selectedPartyId.value =
            partyController.myPartyDetails!.id!;
        partyController.timelineListing = partyController.myTimelineListing;
        partyController.timelinePagination =
            partyController.myTimelinePagination;
        partyController.update();
      }
    });
  }

  ///function  to move to party's details screen
  ///
  goToPartyDetailsScreen(int id, int pageId, {bool? isPrivate = false}) {
    Get.put(PartyController(isParty: true.obs));
    Get.find<PartyController>().isParty.value = true;
    Get.find<PartyController>().partyDetail = null;
    Get.find<PartyController>().update();
    Get.find<PartyController>().selectedPartyId.value = id;
    Get.find<PartyController>().currentPageId.value = pageId;
    Get.find<PartyController>().getPartyDetailRequest(id, isPrivate: false);
    Get.toNamed(routeViewPartyScreen, arguments: isPrivate);
  }

  ///function  to move to organization's details screen
  ///
  goToOrganizationDetailsScreen(int id, int pageId, {bool? isPrivate = false}) {
    Get.put(PartyController(isParty: false.obs));
    Get.find<PartyController>().isParty.value = false;
    Get.find<PartyController>().isPublic.value = !isPrivate!;
    Get.find<PartyController>().update();
    Get.find<PartyController>().partyDetail = null;
    Get.find<PartyController>().update();
    Get.find<PartyController>().selectedPartyId.value = id;
    Get.find<PartyController>().currentPageId.value = pageId;
    Get.find<PartyController>()
        .getOrganizationDetailRequest(id, isPrivate: isPrivate);
    Get.toNamed(routeViewPartyScreen, arguments: isPrivate);
  }

  ///function  to move to vendor's details screen
  ///
  goToVendorDetailsScreen(int id, int pageId, {bool? isPrivate = false}) {
    Get.put(VendorController());
    Get.find<VendorController>().vendorOrBusinessDetail = null;
    Get.find<VendorController>().update();
    Get.find<VendorController>().currentVendorId?.value = id;
    Get.find<VendorController>().currentPageId?.value = pageId;
    Get.find<VendorController>()
        .getVendorOrBusinessDetailRequest(id, isPrivate: isPrivate);
    Get.find<VendorController>().update();
    Get.toNamed(routeViewVendor, arguments: isPrivate!)
        ?.then((value) => Get.delete<VendorController>());
  }

  ///function  to move to vendor's details screen
  ///
  goToUserDetailsScreen(UserGlobal userGlobal,
      {bool removeController = false, isPublicView = true}) {
    Get.put(ProfileViewController());
    Get.find<ProfileViewController>().userGlobal.value = UserGlobal();
    Get.find<ProfileViewController>().timelineListing = null;
    Get.find<UserController>().getUserDetailsRequest(userGlobal.id!,
        isPrivate: !(isPublicView!), getUserTimeline: true);
    Get.find<ProfileViewController>().isPublicView.value = isPublicView;
    Get.find<ProfileViewController>().update();
    Get.toNamed(routesUserProfile, arguments: false)!.then((value) {
      if (removeController == true) {
        Get.delete<ProfileViewController>();
      } else {
        Get.put(ProfileViewController());
        Get.find<ProfileViewController>().isPublicView.value = false;
        Get.find<ProfileViewController>().timelineListing =
            Get.find<ProfileViewController>().myTimelineListing;
        Get.find<ProfileViewController>().mediaListing =
            Get.find<ProfileViewController>().myMediaListing;
        Get.find<ProfileViewController>().mediaPagination =
            Get.find<ProfileViewController>().myMediaPagination;
        Get.find<UserController>().getUserDetailsRequest(
            Get.find<UserController>().userModel.value.id!,
            isPrivate: true,
            getUserTimeline: false);
      }
    });
  }

  followUnFollowOnTap(int? isFollowed, int followableId, int followerableId,
      {String? from = "Discover Main",
      String? pageType = "Politician",
      bool? isGeneralSearch = false}) {
    if (isFollowed == 1) {
      unFollowOnTap(followableId, followerableId,
          from: from, pageType: pageType, isGeneralSearch: isGeneralSearch);
    } else {
      followOnTap(
        followableId,
        followerableId,
        from: from,
        pageType: pageType,
        isGeneralSearch: isGeneralSearch,
      );
    }
  }

  ///post caption read more on tap to read the complete caption of post
  ///
  readMorePostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = discoverSearchModel?.searchedPosts
        ?.indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != null && index != -1) {
      discoverSearchModel?.searchedPosts![index].isExpanded = true;
    }
    update();
  }

  ///post caption read less on tap to hide the most part of caption
  ///
  readLessPostCaption(GlobalTimelineModel? globalTimelineModel) {
    int? index = discoverSearchModel?.searchedPosts!
        .indexWhere((element) => element.id == globalTimelineModel?.id);
    if (index != null && index != -1) {
      discoverSearchModel?.searchedPosts?[index].isExpanded = false;
    }
    update();
  }

  ///put search query to hive
  ///
  putSearchQueryToHive(String text) async {
    final searchBox = Boxes.getDiscoverSearches();
    await searchBox.add(text);
    searchQueries.removeWhere((element) => text.contains(element));
    searchQueries.insert(0, text);
    update();
  }

  ///put search query to hive
  ///
  removeSearchQueryFromHive(int index) async {
    searchQueries.removeAt(index);
    update();
  }

  ///put search query to hive
  ///
  getSearchQueriesFromHive() async {
    return searchQueries;
  }

  ///put search query to hive
  ///
  deleteAllSearchQueries() async {
    searchQueries.clear();
    update();
  }

  /// follow on tap
  ///
  followOnTap(int followableId, int followerableId,
      {String? from = "Discover Main",
      String? pageType = "Politician",
      bool? isGeneralSearch = false}) async {
    GeneralResponseModel? generalResponseModel =
        await Get.find<CommonApiController>()
            .followRequest(followableId, followerableId);
    try {
      if (generalResponseModel?.status?.success == true) {
        if (pageType == PageTypeEnums.Politician.name) {
          followUnFollowEffectForPolitician(followableId,
              isGeneralSearch: isGeneralSearch, isUnfollow: false);
          update();
        } else if (pageType ==
            PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
          followUnFollowEffectForPoliticalParty(followableId,
              isGeneralSearch: isGeneralSearch, isUnfollow: false);
          update();
        } else if (pageType == PageTypeEnums.Organization.name) {
          followUnFollowEffectForOrganization(followableId,
              isGeneralSearch: isGeneralSearch, isUnfollow: false);
          update();
        } else if (pageType == PageTypeEnums.Vendor.name) {
          followUnFollowEffectForVendor(followableId,
              isGeneralSearch: isGeneralSearch, isUnfollow: false);
          update();
        } else if (pageType == PageTypeEnums.User.name) {
          followUnFollowEffectForUsers(followableId,
              isGeneralSearch: isGeneralSearch, isUnfollow: false);
          update();
        }
      }
    } catch (e) {
      log("exception in follow => ${e.toString()}");
    }
  }

  followUnFollowEffectForPoliticalParty(int followableId,
      {bool? isGeneralSearch = false, isUnfollow = false}) {
    try {
      if (isGeneralSearch!) {
        int? index = discoverSearchModel?.suggestedParties
            ?.indexWhere((element) => element.page?.user?.id == followableId);
        if (index != null && index != -1) {
          if (isUnfollow!) {
            discoverSearchModel
                ?.suggestedParties?[index].page?.user?.isFollowed = false;
            discoverSearchModel!.suggestedParties![index].page?.user
                ?.followersCount = (discoverSearchModel!
                        .suggestedParties![index].page?.user?.followersCount ??
                    0) -
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
          } else {
            discoverSearchModel
                ?.suggestedParties?[index].page?.user?.isFollowed = true;
            discoverSearchModel!.suggestedParties![index].page?.user
                ?.followersCount = (discoverSearchModel!
                        .suggestedParties![index].page?.user?.followersCount ??
                    0) +
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
          }
          discoverMainModel?.suggestedParties?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          suggestedPartiesListing?.removeWhere(
              (element) => element.page?.user?.id == followableId);
        }
      } else {
        discoverMainModel?.suggestedParties
            ?.removeWhere((element) => element.page?.user?.id == followableId);

        discoverSearchModel?.suggestedParties
            ?.removeWhere((element) => element.page?.user?.id == followableId);

        suggestedPartiesListing
            ?.removeWhere((element) => element.page?.user?.id == followableId);
        getDiscoverMainData();
        getDiscoverMainData(searchText: searchController.text);
        getSuggestedSeeAllListing(
            pageType: PageTypeEnums.Political_Party.name.replaceAll("_", " "));

        followUnFollowEffectOnUSerFollowingsList(
            isUnfollow: isUnfollow! ? true : false);
      }
      if ((discoverMainModel?.suggestedParties?.length ?? 0) < 10) {
        getDiscoverMainData();
      }
      if ((suggestedPartiesListing?.length ?? 0) < 10) {
        getSuggestedSeeAllListing(
            pageType: PageTypeEnums.Political_Party.name.replaceAll("_", " "));
      }
    } catch (e) {
      log("exception in follow/unfollow effect for political party");
      update();
    }
    update();
  }

  followUnFollowEffectForPolitician(int followableId,
      {bool? isGeneralSearch = false, isUnfollow = false}) {
    try {
      if (isGeneralSearch!) {
        int? index = discoverSearchModel?.suggestedPoliticians
            ?.indexWhere((element) => element.page?.user?.id == followableId);
        if (index != null && index != -1) {
          if (isUnfollow!) {
            discoverSearchModel
                ?.suggestedPoliticians?[index].page?.user?.isFollowed = false;
            discoverSearchModel!.suggestedPoliticians![index].page?.user
                ?.followersCount = (discoverSearchModel!
                        .suggestedPoliticians![index]
                        .page
                        ?.user
                        ?.followersCount ??
                    0) -
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
          } else {
            discoverSearchModel
                ?.suggestedPoliticians?[index].page?.user?.isFollowed = true;
            discoverSearchModel!.suggestedPoliticians![index].page?.user
                ?.followersCount = (discoverSearchModel!
                        .suggestedPoliticians![index]
                        .page
                        ?.user
                        ?.followersCount ??
                    0) +
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
          }
          discoverMainModel?.suggestedPoliticians?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          suggestedPoliticiansListing?.removeWhere(
              (element) => element.page?.user?.id == followableId);
        }
      } else {
        if (isUnfollow == false) {
          discoverMainModel?.suggestedPoliticians?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          discoverSearchModel?.suggestedPoliticians?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          suggestedPoliticiansListing?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        } else {
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
        }
      }
      if (isUnfollow == false) {
        if ((discoverMainModel?.suggestedPoliticians?.length ?? 0) < 10) {
          getDiscoverMainData();
        }
        if ((suggestedPoliticiansListing?.length ?? 0) < 10) {
          getSuggestedSeeAllListing(pageType: PageTypeEnums.Politician.name);
        }
      }
    } catch (e) {
      log("exception in follow/unfollow effect for politician");
      update();
    }
    update();
  }

  followUnFollowEffectForOrganization(int followableId,
      {bool? isGeneralSearch = false, isUnfollow = false}) {
    try {
      if (isGeneralSearch!) {
        int? index = discoverSearchModel?.suggestedOrganizations
            ?.indexWhere((element) => element.page?.user?.id == followableId);
        log("index => ${index}");
        if (index != null && index != -1) {
          if (isUnfollow!) {
            discoverSearchModel
                ?.suggestedOrganizations?[index].page?.user?.isFollowed = false;
            discoverSearchModel!.suggestedOrganizations![index].page?.user
                ?.followersCount = discoverSearchModel!
                    .suggestedOrganizations![index]
                    .page!
                    .user!
                    .followersCount! -
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
          } else {
            discoverSearchModel
                ?.suggestedOrganizations?[index].page?.user?.isFollowed = true;
            discoverSearchModel!.suggestedOrganizations![index].page?.user
                ?.followersCount = (discoverSearchModel!
                        .suggestedOrganizations![index]
                        .page
                        ?.user
                        ?.followersCount ??
                    0) +
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
          }
          discoverMainModel?.suggestedOrganizations?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          suggestedOrganizationsListing?.removeWhere(
              (element) => element.page?.user?.id == followableId);
        }
      } else {
        if (isUnfollow == false) {
          discoverMainModel?.suggestedOrganizations?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          discoverSearchModel?.suggestedOrganizations?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          suggestedOrganizationsListing?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        } else {
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
        }
      }
      if (isUnfollow == false) {
        if ((discoverMainModel?.suggestedOrganizations?.length ?? 0) < 10) {
          getDiscoverMainData();
        }
        if ((suggestedOrganizationsListing?.length ?? 0) < 10) {
          getSuggestedSeeAllListing(pageType: PageTypeEnums.Organization.name);
        }
      } else {}
    } catch (e) {
      log("exception in follow/unfollow effect for organizations");
      update();
    }
    update();
  }

  followUnFollowEffectForVendor(int followableId,
      {bool? isGeneralSearch = false, isUnfollow = false}) {
    log("in vendor effect");
    try {
      if (isGeneralSearch!) {
        int? index = discoverSearchModel?.suggestedVendors
            ?.indexWhere((element) => element.page?.user?.id == followableId);
        if (index != null && index != -1) {
          if (isUnfollow!) {
            discoverSearchModel
                ?.suggestedVendors?[index].page?.user?.isFollowed = false;
            discoverSearchModel!.suggestedVendors![index].page?.user
                ?.followersCount = (discoverSearchModel!
                        .suggestedVendors![index].page?.user?.followersCount ??
                    0) -
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
          } else {
            discoverSearchModel
                ?.suggestedVendors?[index].page?.user?.isFollowed = true;
            discoverSearchModel!.suggestedVendors![index].page?.user
                ?.followersCount = (discoverSearchModel!
                        .suggestedVendors![index].page?.user?.followersCount ??
                    0) +
                1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
          }
          discoverMainModel?.suggestedVendors?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          suggestedVendorsListing?.removeWhere(
              (element) => element.page?.user?.id == followableId);
        }
      } else {
        if (isUnfollow == false) {
          discoverMainModel?.suggestedVendors?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          discoverSearchModel?.suggestedVendors?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          suggestedVendorsListing?.removeWhere(
              (element) => element.page?.user?.id == followableId);
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        } else {
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
        }
      }
      if (isUnfollow == false) {
        if ((discoverMainModel?.suggestedVendors?.length ?? 0) < 10) {
          getDiscoverMainData();
        }
        if ((suggestedVendorsListing?.length ?? 0) < 10) {
          getSuggestedSeeAllListing(pageType: PageTypeEnums.Vendor.name);
        }
      }
    } catch (e) {
      log("exception in follow/unfollow effect for vendor");
      update();
    }
    update();
  }

  followUnFollowEffectForUsers(int followableId,
      {bool? isGeneralSearch = false, isUnfollow = false}) {
    try {
      if (isGeneralSearch!) {
        int? index = discoverSearchModel?.suggestedUsers
            ?.indexWhere((element) => element.id == followableId);
        if (index != null && index != -1) {
          if (isUnfollow!) {
            discoverSearchModel?.suggestedUsers?[index].isFollowed = false;
            discoverSearchModel!.suggestedUsers![index].followersCount =
                discoverSearchModel!.suggestedUsers![index].followersCount! - 1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
          } else {
            discoverSearchModel?.suggestedUsers?[index].isFollowed = true;
            discoverSearchModel!.suggestedUsers![index].followersCount =
                discoverSearchModel!.suggestedUsers![index].followersCount! + 1;
            followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
          }
          discoverMainModel?.suggestedUsers
              ?.removeWhere((element) => element.id == followableId);
          suggestedUsersListing
              ?.removeWhere((element) => element.id == followableId);
        }
      } else {
        if (isUnfollow == false) {
          discoverMainModel?.suggestedUsers
              ?.removeWhere((element) => element.id == followableId);
          discoverSearchModel?.suggestedUsers
              ?.removeWhere((element) => element.id == followableId);
          suggestedUsersListing
              ?.removeWhere((element) => element.id == followableId);
          getDiscoverMainData();
          getDiscoverMainData(searchText: searchController.text);
          getSuggestedSeeAllListing(pageType: PageTypeEnums.User.name);
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        } else {
          followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
        }
      }
      if (isUnfollow == false) {
        if ((discoverMainModel?.suggestedUsers?.length ?? 0) < 10) {
          getDiscoverMainData();
        }
        if ((suggestedUsersListing?.length ?? 0) < 10) {
          getSuggestedSeeAllListing(pageType: PageTypeEnums.User.name);
        }
      }
    } catch (e) {
      log("exception in follow/unfollow effect for users");
      update();
    }
    update();
  }

  ///followUnfollowEffectOnFollowingsListing
  ///
  followUnFollowEffectOnUSerFollowingsList({bool? isUnfollow = false}) {
    if (Get.isRegistered<ProfileViewController>()) {
      log("in profile view followings counter setter");
      if (isUnfollow!) {
        Get.find<ProfileViewController>().userGlobal.value.followingsCount =
            (Get.find<ProfileViewController>()
                        .userGlobal
                        .value
                        .followingsCount ??
                    0) -
                1;
      } else {
        Get.find<ProfileViewController>().userGlobal.value.followingsCount =
            (Get.find<ProfileViewController>()
                        .userGlobal
                        .value
                        .followingsCount ??
                    0) +
                1;
      }
      Get.find<ProfileViewController>().update();
    }
    if (Get.isRegistered<StatesController>()) {
      log("in states followings counter setter");
      if (isUnfollow!) {
        Get.find<StatesController>().statisticsData.last.followingsCount =
            Get.find<StatesController>().statisticsData.last.followingsCount! -
                1;
      } else {
        Get.find<StatesController>().statisticsData.last.followingsCount =
            Get.find<StatesController>().statisticsData.last.followingsCount! +
                1;
      }
      Get.find<StatesController>().update();
    }
  }

  /// unfollow on tap
  ///
  unFollowOnTap(int followableId, int followerableId,
      {String? from = "Discover Main",
      String? pageType = "Politician",
      bool? isGeneralSearch = false}) async {
    GeneralResponseModel? generalResponseModel =
        await Get.find<CommonApiController>()
            .unfollowRequest(followableId, followerableId);
    log("before try");
    try {
      if (generalResponseModel?.status?.success == true) {
        if (pageType == PageTypeEnums.Politician.name) {
          followUnFollowEffectForPolitician(followableId,
              isGeneralSearch: isGeneralSearch, isUnfollow: true);
          update();
        } else if (pageType ==
            PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
          followUnFollowEffectForPoliticalParty(followableId,
              isGeneralSearch: isGeneralSearch, isUnfollow: true);
          update();
        } else if (pageType == PageTypeEnums.Organization.name) {
          followUnFollowEffectForOrganization(followableId,
              isGeneralSearch: isGeneralSearch, isUnfollow: true);
          update();
        } else if (pageType == PageTypeEnums.Vendor.name) {
          followUnFollowEffectForVendor(followableId,
              isGeneralSearch: isGeneralSearch, isUnfollow: true);
          update();
        } else if (pageType == PageTypeEnums.User.name) {
          followUnFollowEffectForUsers(followableId,
              isGeneralSearch: isGeneralSearch, isUnfollow: true);
          update();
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
  getDiscoverMainData(
      {String? searchText, bool? isGeneralSearch = false}) async {
    try {
      GeneralResponseModel? generalResponseModel = await DiscoverRepository()
          .getDiscoverData(ApiHelper.getDiscoverQueryParams(
              searchKeyword: searchText, isGeneralSearch: isGeneralSearch));
      if (generalResponseModel?.status?.success == true &&
          generalResponseModel?.data != null) {
        if (searchText?.isNotEmpty ?? false) {
          discoverSearchModel =
              DiscoverMainModel.fromJson(generalResponseModel?.data);
          updateShowSearchSuggestion(true);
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
    discoverMainModel?.suggestedUsers ??= [];
    discoverMainModel?.suggestedParties ??= [];
    discoverMainModel?.suggestedOrganizations ??= [];
    discoverMainModel?.suggestedVendors ??= [];
    discoverSearchModel?.suggestedVendors ??= [];
    discoverSearchModel?.suggestedPoliticians ??= [];
    discoverSearchModel?.suggestedParties ??= [];
    discoverSearchModel?.suggestedUsers ??= [];
    discoverSearchModel?.suggestedOrganizations ??= [];
    discoverSearchModel?.searchedPosts ??= [];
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
                page: suggestedPoliticiansPagination.currentPage! + 1,
                perPage: 10));
      } else if (pageType ==
          PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
        log(suggestedPartiesPagination.currentPage.toString());
        generalResponseModel = await DiscoverRepository().getDiscoverData(
            ApiHelper.getDiscoverQueryParams(
                pageType: pageType,
                page: suggestedPartiesPagination.currentPage! + 1,
                perPage: 10));
      } else if (pageType == PageTypeEnums.Organization.name) {
        generalResponseModel = await DiscoverRepository().getDiscoverData(
            ApiHelper.getDiscoverQueryParams(
                pageType: pageType,
                page: suggestedOrganizationsPagination.currentPage! + 1,
                perPage: 10));
      } else if (pageType == PageTypeEnums.Vendor.name) {
        generalResponseModel = await DiscoverRepository().getDiscoverData(
            ApiHelper.getDiscoverQueryParams(
                pageType: pageType,
                page: suggestedVendorsPagination.currentPage! + 1,
                perPage: 10));
      } else if (pageType == PageTypeEnums.User.name) {
        generalResponseModel = await DiscoverRepository().getDiscoverData(
          ApiHelper.getDiscoverQueryParams(
              pageType: pageType,
              page: suggestedUsersPagination.currentPage! + 1,
              perPage: 10),
        );
      }
    } else {
      generalResponseModel = await DiscoverRepository().getDiscoverData(
          ApiHelper.getDiscoverQueryParams(
              pageType: pageType, perPage: 10, page: 1));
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
    if (pageType == PageTypeEnums.Politician.name) {
      suggestedPoliticiansListing ??= [];
    } else if (pageType ==
        PageTypeEnums.Political_Party.name.replaceAll("_", " ")) {
      suggestedPartiesListing ??= [];
    } else if (pageType == PageTypeEnums.Organization.name) {
      suggestedOrganizationsListing ??= [];
    } else if (pageType == PageTypeEnums.Vendor.name) {
      suggestedVendorsListing ??= [];
    } else if (pageType == PageTypeEnums.User.name) {
      suggestedUsersListing ??= [];
    }
    update();
  }
}
