import 'dart:developer';

import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/model/global/states_models/EndorsedModel.dart';
import 'package:select_elect/model/global/states_models/Endorsement.dart';
import 'package:select_elect/model/global/states_models/Follower.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/endorsement_model.dart';
import 'package:select_elect/model/local/volunteer_model.dart';
import 'package:select_elect/model/local/volunteerable_model.dart';
import 'package:select_elect/repositories/common_repository.dart';
import 'package:select_elect/utils/util.dart';

class StatesController extends GetxController {
  GlobalKey<FormState> statesFormKey = GlobalKey();
  LocalVolunteerModel? localVolunteerModel = LocalVolunteerModel();
  LocalEndorsementModel? localEndorsementModel = LocalEndorsementModel();
  List<GlobalPoliticianModel>? myPoliticians;
  List<GlobalVendorModel>? myParties;
  List<GlobalVendorModel>? pyOrganizations;
  List<GlobalVendorModel>? myVendors;

  List<Follower>? followers;
  List<Follower>? followings;
  List<Follower>? likings;
  List<Follower>? likers;
  List<Endorsement>? endorsements;
  List<EndorsedModel>? endorsedListing;
  int? currentId;

  ///pagination models
  ///
  GlobalPaginationModel followersPagination = GlobalPaginationModel();
  GlobalPaginationModel likersPagination = GlobalPaginationModel();
  GlobalPaginationModel likingsPagination = GlobalPaginationModel();
  GlobalPaginationModel followingsPagination = GlobalPaginationModel();
  GlobalPaginationModel endorsementsPagination = GlobalPaginationModel();
  GlobalPaginationModel endorsedPagination = GlobalPaginationModel();

  ///on in it
  @override
  onInit() {
    super.onInit();
  }

  ///data assignment of user whom we are volunteering
  ///
  localEndorsementSetter(int id, String partyName, String displayName,
      String profileImage, PoliticalExperienceModel politicalExperienceModel) {
    localEndorsementModel?.endorseAbleModel = VolunteerAbleModel();
    localEndorsementModel?.endorseAbleModel?.id = id;
    localEndorsementModel?.endorseAbleModel?.partyName = partyName;
    localEndorsementModel?.endorseAbleModel?.displayName = displayName;
    localEndorsementModel?.endorseAbleModel?.profileImage = profileImage;
    localEndorsementModel?.endorseAbleModel?.currentOrLastPosition =
        politicalExperienceModel;
    update();
  }

  ///data assignment of user whom we are volunteering
  ///
  localVolunteerSetter(int id, String partyName, String displayName,
      String profileImage, PoliticalExperienceModel politicalExperienceModel) {
    localVolunteerModel?.volunteerAbleModel = VolunteerAbleModel();
    localVolunteerModel?.volunteerAbleModel?.id = id;
    localVolunteerModel?.volunteerAbleModel?.partyName = partyName;
    localVolunteerModel?.volunteerAbleModel?.displayName = displayName;
    localVolunteerModel?.volunteerAbleModel?.profileImage = profileImage;
    localVolunteerModel?.volunteerAbleModel?.currentOrLastPosition =
        politicalExperienceModel;
    update();
  }

  ///updating followers data
  ///
  addDataToFollowers(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      followers ??= [];
      followers!.addAll(List<Follower>.from(
              generalResponseModel?.data.map((e) => Follower.fromJson(e)))
          .toList());
    } else {
      followers = List<Follower>.from(
          generalResponseModel?.data.map((e) => Follower.fromJson(e))).toList();
    }
    followersPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating followers data
  ///
  addDataToFollowings(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      followings ??= [];
      followings!.addAll(List<Follower>.from(
              generalResponseModel?.data.map((e) => Follower.fromJson(e)))
          .toList());
    } else {
      followings = List<Follower>.from(
          generalResponseModel?.data.map((e) => Follower.fromJson(e))).toList();
    }
    followingsPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating followers data
  ///
  addDataToLikers(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      likers ??= [];
      likers!.addAll(List<Follower>.from(
              generalResponseModel?.data.map((e) => Follower.fromJson(e)))
          .toList());
    } else {
      likers = List<Follower>.from(
          generalResponseModel?.data.map((e) => Follower.fromJson(e))).toList();
    }
    likersPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating followers data
  ///
  addDataToLikings(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      likings ??= [];
      likings!.addAll(List<Follower>.from(
              generalResponseModel?.data.map((e) => Follower.fromJson(e)))
          .toList());
    } else {
      likings = List<Follower>.from(
          generalResponseModel?.data.map((e) => Follower.fromJson(e))).toList();
    }
    likingsPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating endorsements data
  ///
  addDataToEndorsements(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      endorsements ??= [];
      endorsements!.addAll(List<Endorsement>.from(
              generalResponseModel?.data.map((e) => Endorsement.fromJson(e)))
          .toList());
    } else {
      endorsements = List<Endorsement>.from(
              generalResponseModel?.data.map((e) => Endorsement.fromJson(e)))
          .toList();
    }
    endorsementsPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    update();
  }

  ///updating endorsements data
  ///
  addDataToEndorsedListing(GeneralResponseModel? generalResponseModel,
      {bool? updatePage = false}) {
    if (updatePage!) {
      endorsedListing ??= [];
      endorsedListing!.addAll(List<EndorsedModel>.from(
              generalResponseModel?.data.map((e) => EndorsedModel.fromJson(e)))
          .toList());
    } else {
      endorsedListing = List<EndorsedModel>.from(
              generalResponseModel?.data.map((e) => EndorsedModel.fromJson(e)))
          .toList();
    }
    endorsedPagination =
        generalResponseModel?.globalPaginationModel ?? GlobalPaginationModel();
    endorsedListing ??= [];
    update();
  }

  ///get states listing
  ///
  getStatesListing(int id,
      {String? action = "Followers",
      String? type,
      bool? updatePage = false}) async {
    try {
      GeneralResponseModel? generalResponseModel = await CommonRepository()
          .getStatesListingRepoFunction(ApiHelper()
              .getCustomStatesListingParams(
                  action: action, type: type, id: id));
      if (generalResponseModel?.status?.success == true) {
        if (action == StatesEnums.Followers.name) {
          addDataToFollowers(generalResponseModel, updatePage: updatePage);
        }
        if (action == StatesEnums.Followings.name) {
          addDataToFollowings(generalResponseModel, updatePage: updatePage);
        }
        if (action == StatesEnums.Likers.name) {
          addDataToLikers(generalResponseModel, updatePage: updatePage);
        }
        if (action == StatesEnums.Likings.name) {
          addDataToLikings(generalResponseModel, updatePage: updatePage);
        }
        if (action == StatesEnums.Endorsements.name) {
          addDataToEndorsements(generalResponseModel, updatePage: updatePage);
        }
        if (action == StatesEnums.Endorsed.name) {
          addDataToEndorsedListing(generalResponseModel,
              updatePage: updatePage);
        }
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get states listing => ${e.toString()}");
    }
    followers ??= [];
    followings ??= [];
    likers ??= [];
    likings ??= [];
    update();
  }
}
