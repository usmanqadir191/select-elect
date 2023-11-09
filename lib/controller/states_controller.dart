import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/common_api_controller.dart';
import 'package:select_elect/controller/discover_controller.dart';
import 'package:select_elect/controller/party_controller.dart';
import 'package:select_elect/controller/politician_controller.dart';
import 'package:select_elect/controller/profile_view_controller.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/page.dart' as page;
import 'package:select_elect/model/global/states_models/EndorsedModel.dart';
import 'package:select_elect/model/global/states_models/Endorsement.dart';
import 'package:select_elect/model/global/states_models/follower.dart';
import 'package:select_elect/model/global/states_models/global_volunteer_model.dart';
import 'package:select_elect/model/global/states_models/global_volunteered_model.dart'
    as volunteered;
import 'package:select_elect/model/global/states_models/volunteer_work_types.dart';
import 'package:select_elect/model/global/user_global.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/endorsement_model.dart';
import 'package:select_elect/model/local/history_models/profile_stattistics_model.dart';
import 'package:select_elect/model/local/volunteer_model.dart';
import 'package:select_elect/model/local/volunteerable_model.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/utils/util.dart';

class StatesController extends GetxController {
  GlobalKey<FormState> statesFormKey = GlobalKey();
  LocalVolunteerModel? localVolunteerModel = LocalVolunteerModel();
  LocalEndorsementModel? localEndorsementModel = LocalEndorsementModel();
  RxBool isLoadingMoreData = false.obs;
  List<ProfileStatisticsModel> statisticsData = [];
  volunteered.GlobalVolunteeredModel? selectedVolunteered;
  GlobalVolunteers? selectedVolunteer;

  ///scroll controllers
  ///
  ScrollController followersScrollController = ScrollController();
  ScrollController followingsScrollController = ScrollController();
  ScrollController endorsementsScrollController = ScrollController();
  ScrollController endorsedScrollController = ScrollController();
  ScrollController volunteeredScrollController = ScrollController();
  ScrollController volunteersScrollController = ScrollController();
  ScrollController likersScrollController = ScrollController();
  ScrollController likingsScrollController = ScrollController();

  ///on in it
  @override
  onInit() {
    addListenerToFollowersListing();
    addListenerToFollowingsListing();
    addListenerToEndorsedListing();
    addListenerToEndorsementsListing();
    addListenerToLikersListing();
    addListenerToLikingsListing();
    super.onInit();
  }

  ///update states total count of a user/voter
  ///
  updateUserStatesTotalCount(UserGlobal userGlobal) {
    ProfileStatisticsModel profileStatisticsModel = ProfileStatisticsModel();
    profileStatisticsModel.followersCount = userGlobal.followersCount ?? 0;

    profileStatisticsModel.followingsCount = userGlobal.followingsCount ?? 0;
    profileStatisticsModel.endorsedCount = userGlobal.endorsedCount ?? 0;
    profileStatisticsModel.volunteeredCount = userGlobal.volunteeredCount ?? 0;
    statisticsData ??= [];
    statisticsData.add(profileStatisticsModel);
    update();
  }

  ///updateSelectedVolunteerTypes
  ///
  updateSelectedVolunteerTypes(int type) {
    localVolunteerModel?.volunteerType ??= [];
    if (localVolunteerModel?.volunteerType?.contains(type) ?? false) {
      localVolunteerModel?.volunteerType?.remove(type);
    } else {
      localVolunteerModel?.volunteerType?.add(type);
    }
    update();
  }

  ///update states total count for page
  ///
  updatePageStatesTotalCount(page.Page page) {
    ProfileStatisticsModel profileStatisticsModel = ProfileStatisticsModel();
    profileStatisticsModel.followersCount = page.user?.followersCount ?? 0;
    profileStatisticsModel.followingsCount = page.user?.followingsCount ?? 0;
    profileStatisticsModel.endorsedCount = page.likesCount ?? 0;
    profileStatisticsModel.volunteeredCount = page.volunteeredCount ?? 0;
    profileStatisticsModel.endorsementsCount = page.endorsementsCount ?? 0;
    profileStatisticsModel.endorsedCount = page.endorsedCount ?? 0;
    profileStatisticsModel.volunteersCount = page.volunteersCount ?? 0;
    statisticsData.add(profileStatisticsModel);
    update();
  }

  ///data assignment of user whom we are volunteering
  ///
  localEndorsementSetter(int id, String partyName, String displayName,
      String profileImage, PoliticalExperienceModel? politicalExperienceModel,
      {PageTypeEnums? pageTypeEnums = PageTypeEnums.Politician}) {
    try {
      localEndorsementModel?.endorseAbleModel = VolunteerAbleModel();
      localEndorsementModel?.endorseAbleModel?.id = id;
      localEndorsementModel?.endorseAbleModel?.partyName = partyName;
      localEndorsementModel?.endorseAbleModel?.displayName = displayName;
      localEndorsementModel?.endorseAbleModel?.profileImage = profileImage;
      localEndorsementModel?.endorseAbleModel?.currentOrLastPosition =
          politicalExperienceModel;
      localEndorsementModel?.pageTypeEnums = pageTypeEnums;
    } catch (e) {
      log("exception in go to endorse => ${e.toString()}");
    }
    update();
  }

  ///data assignment of user whom we are volunteering
  ///
  localVolunteerSetter(
      int id,
      int pageId,
      String partyName,
      String displayName,
      String profileImage,
      PoliticalExperienceModel? politicalExperienceModel,
      GlobalVolunteerModel? globalVolunteerModel,
      {bool? isUpdate = false,
      PageTypeEnums? pageTypeEnums = PageTypeEnums.Politician}) {
    localVolunteerModel?.volunteerAbleModel = VolunteerAbleModel();
    localVolunteerModel?.volunteerAbleModel?.id = id;
    localVolunteerModel?.volunteerAbleModel?.pageId = pageId;
    localVolunteerModel?.volunteerAbleModel?.partyName = partyName;
    localVolunteerModel?.volunteerAbleModel?.displayName = displayName;
    localVolunteerModel?.volunteerAbleModel?.profileImage = profileImage;
    localVolunteerModel?.isUpdate = isUpdate;
    localVolunteerModel?.pageTypeEnums = pageTypeEnums;
    localVolunteerModel?.volunteerAbleModel?.currentOrLastPosition =
        politicalExperienceModel;
    if (globalVolunteerModel != null) {
      localVolunteerModel?.volunteerType = [];
      for (VolunteerWorkTypes workType
          in globalVolunteerModel.volunteerWorkTypes ?? []) {
        localVolunteerModel?.volunteerType?.add(workType.id!);
      }
      log("message: ${globalVolunteerModel.message}");
      localVolunteerModel?.message = globalVolunteerModel.message;
    }
    update();
  }

  ///adding listener to states lsiting
  ///
  ///function to add listener to followers listing
  ///
  addListenerToFollowersListing() {
    followersScrollController.addListener(() {
      if (followersScrollController.position.maxScrollExtent ==
          followersScrollController.position.pixels) {
        if ((statisticsData.last.followersPagination?.currentPage ?? 0) <
            (statisticsData.last.followersPagination?.lastPage ?? 0)) {
          getStatesListing(statisticsData.last.userId!,
              action: StatesEnums.Followers.name,
              type: PageTypeEnums.User.name,
              updatePage: true);
        }
      }
    });
  }

  ///function to add listener to followings listing
  ///
  addListenerToFollowingsListing() {
    followingsScrollController.addListener(() {
      if (followingsScrollController.position.maxScrollExtent ==
          followingsScrollController.position.pixels) {
        if ((statisticsData.last.followingsPagination?.currentPage ?? 0) <
            (statisticsData.last.followingsPagination?.lastPage ?? 0)) {
          getStatesListing(statisticsData.last.userId!,
              action: StatesEnums.Followings.name,
              type: PageTypeEnums.User.name,
              updatePage: true);
        }
      }
    });
  }

  ///function to add listener to followings listing
  ///
  addListenerToEndorsedListing() {
    endorsedScrollController.addListener(() {
      if (endorsedScrollController.position.maxScrollExtent ==
          endorsedScrollController.position.pixels) {
        if ((statisticsData.last.endorsedPagination?.currentPage ?? 0) <
            (statisticsData.last.endorsedPagination?.lastPage ?? 0)) {
          getStatesListing(statisticsData.last.userId!,
              action: StatesEnums.Endorsed.name,
              type: PageTypeEnums.User.name,
              updatePage: true);
        }
      }
    });
  }

  ///function to add listener to followings listing
  ///
  addListenerToLikingsListing() {
    likingsScrollController.addListener(() {
      if (likingsScrollController.position.maxScrollExtent ==
          likingsScrollController.position.pixels) {
        if ((statisticsData.last.likingsPagination?.currentPage ?? 0) <
            (statisticsData.last.likingsPagination?.lastPage ?? 0)) {
          getStatesListing(statisticsData.last.pageId!,
              action: StatesEnums.Likings.name,
              type: PageTypeEnums.Page.name,
              updatePage: true);
        }
      }
    });
  }

  ///function to add listener to volunteers listing
  ///
  addListenerToVolunteersListing() {
    volunteersScrollController.addListener(() {
      if (volunteersScrollController.position.maxScrollExtent ==
          volunteersScrollController.position.pixels) {
        if ((statisticsData.last.volunteersPagination?.currentPage ?? 0) <
            (statisticsData.last.volunteersPagination?.lastPage ?? 0)) {
          getStatesListing(statisticsData.last.pageId!,
              action: StatesEnums.Volunteers.name,
              type: PageTypeEnums.Page.name,
              updatePage: true);
        }
      }
    });
  }

  ///function to add listener to volunteers listing
  ///
  addListenerToVolunteeredListing() {
    volunteeredScrollController.addListener(() {
      if (volunteeredScrollController.position.maxScrollExtent ==
          volunteeredScrollController.position.pixels) {
        if ((statisticsData.last.volunteeredPagination?.currentPage ?? 0) <
            (statisticsData.last.volunteeredPagination?.lastPage ?? 0)) {
          getStatesListing(statisticsData.last.userId!,
              action: StatesEnums.Volunteered.name,
              type: PageTypeEnums.User.name,
              updatePage: true);
        }
      }
    });
  }

  ///function to add listener to followings listing
  ///
  addListenerToLikersListing() {
    likersScrollController.addListener(() {
      if (likersScrollController.position.maxScrollExtent ==
          likersScrollController.position.pixels) {
        if ((statisticsData.last.likersPagination?.currentPage ?? 0) <
            (statisticsData.last.likersPagination?.lastPage ?? 0)) {
          getStatesListing(statisticsData.last.pageId!,
              action: StatesEnums.Likers.name,
              type: PageTypeEnums.Page.name,
              updatePage: true);
        }
      }
    });
  }

  ///function to add listener to followings listing
  ///
  addListenerToEndorsementsListing() {
    endorsementsScrollController.addListener(() {
      if (endorsementsScrollController.position.maxScrollExtent ==
          endorsementsScrollController.position.pixels) {
        if ((statisticsData.last.endorsementsPagination?.currentPage ?? 0) <
            (statisticsData.last.endorsementsPagination?.lastPage ?? 0)) {
          getStatesListing(statisticsData.last.userId!,
              action: StatesEnums.Endorsements.name,
              type: PageTypeEnums.User.name,
              updatePage: true);
        }
      }
    });
  }

  ///followUnFollowEffectsForFollowers
  ///
  followUnFollowEffectForFollowers(int followableId, {bool? isFollow = false}) {
    if (isFollow!) {
      int? index = statisticsData.last.followers
          ?.indexWhere((element) => element.id == followableId);
      if (index != null && index != -1) {
        statisticsData.last.followers?[index].isFollowed = true;
        update();
      }
    } else {
      log("in else");
      int? index = statisticsData.last.followers
          ?.indexWhere((element) => element.id == followableId);
      if (index != null && index != -1) {
        statisticsData.last.followers?[index].isFollowed = false;
        update();
      }
    }
  }

  ///follow Un Follow Effects For Followings listing
  ///
  followUnFollowEffectForFollowings(int followableId,
      {bool? isFollow = false}) {
    statisticsData.last.followings
        ?.removeWhere((element) => element.id == followableId);
    if ((statisticsData.last.followings?.length ?? 0) < 15) {
      getStatesListing(Get.find<UserController>().userModel.value.id!,
          action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
    }
    update();
  }

  ///updating followers data
  ///
  addDataToFollowers(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      statisticsData.last.followers ??= [];
      statisticsData.last.followers!.addAll(List<UserGlobal>.from(
              generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
          .toList());
    } else {
      statisticsData.last.followers = List<UserGlobal>.from(
              generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
          .toList();
    }
    statisticsData.last.followersPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating followers data
  ///
  addDataToFollowings(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      statisticsData.last.followings ??= [];
      statisticsData.last.followings!.addAll(List<UserGlobal>.from(
              generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
          .toList());
    } else {
      statisticsData.last.followings = List<UserGlobal>.from(
              generalResponseModel?.data.map((e) => UserGlobal.fromJson(e)))
          .toList();
    }
    statisticsData.last.followingsPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating followers data
  ///
  addDataToLikers(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      statisticsData.last.likers ??= [];
      statisticsData.last.likers!.addAll(List<Follower>.from(
              generalResponseModel?.data.map((e) => Follower.fromJson(e)))
          .toList());
    } else {
      statisticsData.last.likers = List<Follower>.from(
          generalResponseModel?.data.map((e) => Follower.fromJson(e))).toList();
    }
    statisticsData.last.likersPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating followers data
  ///
  addDataToLikings(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      statisticsData.last.likings ??= [];
      statisticsData.last.likings!.addAll(List<Follower>.from(
              generalResponseModel?.data.map((e) => Follower.fromJson(e)))
          .toList());
    } else {
      statisticsData.last.likings = List<Follower>.from(
          generalResponseModel?.data.map((e) => Follower.fromJson(e))).toList();
    }
    statisticsData.last.likingsPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating endorsements data
  ///
  addDataToEndorsements(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      statisticsData.last.endorsements ??= [];
      statisticsData.last.endorsements!.addAll(List<Endorsement>.from(
              generalResponseModel?.data.map((e) => Endorsement.fromJson(e)))
          .toList());
    } else {
      statisticsData.last.endorsements = List<Endorsement>.from(
              generalResponseModel?.data.map((e) => Endorsement.fromJson(e)))
          .toList();
    }
    statisticsData.last.endorsementsPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating endorsements data
  ///
  addDataToEndorsedListing(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      statisticsData.last.endorsedListing ??= [];
      statisticsData.last.endorsedListing!.addAll(List<EndorsedModel>.from(
              generalResponseModel?.data.map((e) => EndorsedModel.fromJson(e)))
          .toList());
    } else {
      statisticsData.last.endorsedListing = List<EndorsedModel>.from(
              generalResponseModel?.data.map((e) => EndorsedModel.fromJson(e)))
          .toList();
    }
    statisticsData.last.endorsedPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    statisticsData.last.endorsedListing ??= [];
    update();
  }

  ///updating endorsements data
  ///
  addDataToVolunteersListing(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      statisticsData.last.volunteersListing ??= [];
      statisticsData.last.volunteersListing!.addAll(List<GlobalVolunteers>.from(
          generalResponseModel?.data
              .map((e) => GlobalVolunteers.fromJson(e))).toList());
    } else {
      statisticsData.last.volunteersListing = List<GlobalVolunteers>.from(
          generalResponseModel?.data
              .map((e) => GlobalVolunteers.fromJson(e))).toList();
    }
    statisticsData.last.volunteersPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    statisticsData.last.volunteersListing ??= [];
    update();
  }

  ///updating volunteered data
  ///
  addDataToVolunteeredListing(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      statisticsData.last.volunteeredListing ??= [];
      statisticsData.last.volunteeredListing!.addAll(
          List<volunteered.GlobalVolunteeredModel>.from(generalResponseModel
                  ?.data
                  .map((e) => volunteered.GlobalVolunteeredModel.fromJson(e)))
              .toList());
    } else {
      statisticsData.last.volunteeredListing =
          List<volunteered.GlobalVolunteeredModel>.from(generalResponseModel
                  ?.data
                  .map((e) => volunteered.GlobalVolunteeredModel.fromJson(e)))
              .toList();
    }
    statisticsData.last.volunteeredPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    statisticsData.last.volunteeredListing ??= [];
    update();
  }

  ///get states listing
  ///
  getStatesListing(int id,
      {String? action = "Followers",
      String? type,
      bool? updatePage = false}) async {
    int currentPage = 1;
    statisticsData.last.followers ??= null;
    statisticsData.last.followings ??= null;
    statisticsData.last.likers ??= null;
    statisticsData.last.likings ??= null;
    statisticsData.last.endorsements ??= null;
    statisticsData.last.endorsedListing ??= null;
    statisticsData.last.volunteersListing ??= null;
    statisticsData.last.volunteeredListing ??= null;
    if (updatePage!) {
      isLoadingMoreData.value = true;
      update();
      if (action == StatesEnums.Followers.name) {
        currentPage =
            (statisticsData.last.followersPagination?.currentPage ?? 0) + 1;
      } else if (action == StatesEnums.Followings.name) {
        currentPage =
            (statisticsData.last.followingsPagination?.currentPage ?? 0) + 1;
      } else if (action == StatesEnums.Likers.name) {
        currentPage =
            (statisticsData.last.likersPagination?.currentPage ?? 0) + 1;
      } else if (action == StatesEnums.Likings.name) {
        currentPage =
            (statisticsData.last.likingsPagination?.currentPage ?? 0) + 1;
      } else if (action == StatesEnums.Endorsements.name) {
        currentPage =
            (statisticsData.last.endorsementsPagination?.currentPage ?? 0) + 1;
      } else if (action == StatesEnums.Endorsed.name) {
        currentPage =
            (statisticsData.last.endorsedPagination?.currentPage ?? 0) + 1;
      } else if (action == StatesEnums.Volunteers.name) {
        currentPage =
            (statisticsData.last.volunteersPagination?.currentPage ?? 0) + 1;
      } else {
        currentPage =
            (statisticsData.last.volunteeredPagination?.currentPage ?? 0) + 1;
      }
    }
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getStatesListingRepoFunction(ApiHelper()
              .getCustomStatesListingParams(
                  action: action,
                  type: type,
                  id: id,
                  page: currentPage,
                  perPage: 15));
      isLoadingMoreData.value = false;
      update();
      if (generalResponseModel?.status?.success == true) {
        if (action == StatesEnums.Followers.name) {
          addDataToFollowers(generalResponseModel, updatePage: updatePage);
        } else if (action == StatesEnums.Followings.name) {
          addDataToFollowings(generalResponseModel, updatePage: updatePage);
        } else if (action == StatesEnums.Likers.name) {
          addDataToLikers(generalResponseModel, updatePage: updatePage);
        } else if (action == StatesEnums.Likings.name) {
          addDataToLikings(generalResponseModel, updatePage: updatePage);
        } else if (action == StatesEnums.Endorsements.name) {
          addDataToEndorsements(generalResponseModel, updatePage: updatePage);
        } else if (action == StatesEnums.Endorsed.name) {
          addDataToEndorsedListing(generalResponseModel,
              updatePage: updatePage);
        } else if (action == StatesEnums.Volunteers.name) {
          addDataToVolunteersListing(generalResponseModel,
              updatePage: updatePage);
        } else if (action == StatesEnums.Volunteered.name) {
          addDataToVolunteeredListing(generalResponseModel,
              updatePage: updatePage);
        }
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      isLoadingMoreData.value = false;
      log("exception in get states listing => ${e.toString()}");
    }
    statisticsData.last.followers ??= [];
    statisticsData.last.endorsements ??= [];
    statisticsData.last.endorsedListing ??= [];
    statisticsData.last.followings ??= [];
    statisticsData.last.likers ??= [];
    statisticsData.last.likings ??= [];
    update();
  }

  ///follow effect
  ///
  followEffectOnStatesListing(int followerableId, int followableId) {
    int? index = statisticsData.last.followers
        ?.indexWhere((element) => element.id == followerableId);
    if (index != null) {
      statisticsData.last.followers?[index].isFollowed = true;
    }
    if (Get.isRegistered<ProfileViewController>() &&
        Get.find<ProfileViewController>().userProfileDetailsList.isNotEmpty) {
      Get.find<ProfileViewController>()
          .userProfileDetailsList
          .last
          .userGlobal
          ?.followingsCount = Get.find<ProfileViewController>()
              .userProfileDetailsList
              .last
              .userGlobal!
              .followingsCount! +
          1;
    }
    if (Get.isRegistered<PoliticianController>()) {
      Get.find<PoliticianController>().getFollowingPoliticiansListing(
          Get.find<UserController>().userModel.value.id!,
          type: PageTypeEnums.User.name);
    }
    if (Get.isRegistered<PartyController>()) {
      Get.find<PartyController>().getFollowingPartiesListing(
          Get.find<UserController>().userModel.value.id!,
          type: PageTypeEnums.User.name);
    }
    if (Get.isRegistered<VendorController>()) {
      ///TODO of followings vendors listing
    }
    if (Get.isRegistered<DiscoverSearchController>()) {
      DiscoverSearchController discoverSearchController =
          Get.find<DiscoverSearchController>();

      discoverSearchController
          .followUnFollowEffectForOrganization(followableId);
      discoverSearchController
          .followUnFollowEffectForPoliticalParty(followableId);
      discoverSearchController.followUnFollowEffectForUsers(followableId);
      discoverSearchController.followUnFollowEffectForVendor(followableId);
      discoverSearchController.followUnFollowEffectForPolitician(followableId);
    }
    update();
  }

  unFollowEffectOnFollowingsListing(int followableId) {
    statisticsData.last.followings
        ?.removeWhere((element) => element.id == followableId);
    update();
  }

  ////FOLLOW ON TAP FUNCTION
  ///
  /// follow on tap
  ///
  unFollowOnTap(int followableId, int followerableId,
      {bool? fromFollowers = true}) async {
    Util.showLoading(AppTexts.processing);
    GeneralResponseModel? generalResponseModel =
        await Get.find<CommonApiController>()
            .unfollowRequest(followableId, followerableId);
    log("before try");
    try {
      if (generalResponseModel?.status?.success == true) {
        if (fromFollowers!) {
          int? index = statisticsData.last.followers!
              .indexWhere((element) => element.id == followableId);
          if (index != -1) {
            statisticsData.last.followers?[index].isFollowed = false;
          }
        } else {
          statisticsData.last.followings
              ?.removeWhere((element) => element.id == followableId);
          if ((statisticsData.last.followings?.length ?? 0) < 15) {
            getStatesListing(Get.find<UserController>().userModel.value.id!,
                action: StatesEnums.Followings.name,
                type: PageTypeEnums.User.name);
          }
        }
        Get.find<DiscoverSearchController>()
            .followUnFollowEffectOnUSerFollowingsList(isUnfollow: true);
        update();
      } else if (generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showErrorSnackBar(generalResponseModel!.status!.message!);
      }
    } catch (e) {
      Util.dismiss();
      Util.showErrorSnackBar(AppTexts.errorTryAGainLater);

      log("exception in unfollow decrement ${e.toString()}");
    }
  }

  ///// /// follow on tap
//   ///
  followOnTap(int followableId, int followerableId,
      {bool? fromFollowers = true}) async {
    Util.showLoading(AppTexts.processing);
    GeneralResponseModel? generalResponseModel =
        await Get.find<CommonApiController>()
            .followRequest(followableId, followerableId);
    try {
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        if (fromFollowers!) {
          int index = statisticsData.last.followers!
              .indexWhere((element) => element.id == followableId);
          if (index != -1) {
            statisticsData.last.followers?[index].isFollowed = true;
          }
        }
        Get.find<DiscoverSearchController>()
            .followUnFollowEffectOnUSerFollowingsList(isUnfollow: false);
        getStatesListing(followerableId,
            action: StatesEnums.Followings.name, type: PageTypeEnums.User.name);
        update();
      } else if (generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showErrorSnackBar(generalResponseModel!.status!.message!);
      }
    } catch (e) {
      Util.dismiss();
      Util.showErrorSnackBar(AppTexts.errorTryAGainLater);
      log("exception in follow => ${e.toString()}");
    }
  }

  ///become a volunteer request
  ///

  becomeAVolunteerRequest(LocalVolunteerModel localVolunteerModel) async {
    Util.showLoading(AppTexts.processing);
    print(localVolunteerModel.pageTypeEnums);
    try {
      GeneralResponseModel? generalResponseModel =
          await Get.find<CommonApiController>()
              .becomeVolunteerRequest(localVolunteerModel);
      if (generalResponseModel?.status?.success == true) {
        Util.dismiss();
        if (Get.isRegistered<PoliticianController>() &&
            localVolunteerModel.pageTypeEnums == PageTypeEnums.Politician) {
          Get.find<PoliticianController>().getPoliticianDetailRequest(
              localVolunteerModel.volunteerAbleModel!.id!,
              isPrivate: false);
        } else if (Get.isRegistered<PartyController>() &&
            localVolunteerModel.pageTypeEnums ==
                PageTypeEnums.Political_Party) {
          Get.find<PartyController>().getPartyDetailRequest(
              localVolunteerModel.volunteerAbleModel!.id!,
              isPrivate: false);
        } else if (Get.isRegistered<PartyController>() &&
            localVolunteerModel.pageTypeEnums == PageTypeEnums.Organization) {
          Get.find<PartyController>().getOrganizationDetailRequest(
              localVolunteerModel.volunteerAbleModel!.id!,
              isPrivate: false);
        }
        update();
        Get.back();
      } else if (generalResponseModel?.status?.message != null) {
        Util.dismiss();
        Util.showErrorSnackBar(generalResponseModel!.status!.message!);
      }
    } catch (e) {
      Util.dismiss();
      Util.showErrorSnackBar(AppTexts.errorTryAGainLater);
      log("exception in become a volunteer statistic request => ${e.toString()}");
    }
  }
}
