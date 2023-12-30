import 'package:flutter/material.dart';
import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/states_models/_endorsement.dart';
import 'package:select_elect/model/global/states_models/endorsed_model.dart';
import 'package:select_elect/model/global/states_models/follower.dart';
import 'package:select_elect/model/global/states_models/global_volunteer_model.dart';
import 'package:select_elect/model/global/states_models/global_volunteered_model.dart'
    as volunteered;
import 'package:select_elect/model/global/user_global.dart';

class ProfileStatisticsModel {
  int? followersCount = 0;
  int? followingsCount = 0;
  int? endorsedCount = 0;
  int? endorsementsCount = 0;
  int? volunteeredCount = 0;
  int? volunteersCount = 0;
  int? likesCount = 0;
  int index;
  List<UserGlobal>? followers;
  List<UserGlobal>? followings;
  List<Follower>? likings;
  List<Follower>? likers;
  List<EndorsementModel>? endorsements;
  ScrollController followersScrollController = ScrollController();
  ScrollController followingsScrollController = ScrollController();
  ScrollController endorsementsScrollController = ScrollController();
  ScrollController endorsedScrollController = ScrollController();
  ScrollController volunteeredScrollController = ScrollController();
  ScrollController volunteersScrollController = ScrollController();
  ScrollController likersScrollController = ScrollController();
  ScrollController likingsScrollController = ScrollController();
  List<EndorsedModel>? endorsedListing;
  List<EndorsementModel>? endorsedList;
  List<GlobalVolunteers>? volunteersListing;
  List<volunteered.GlobalVolunteeredModel>? volunteeredListing;
  int? userId;
  int? pageId;
  PageTypeEnums pageType;
  GlobalPaginationModel? followersPagination;
  GlobalPaginationModel? likersPagination;
  GlobalPaginationModel? likingsPagination;
  GlobalPaginationModel? followingsPagination;
  GlobalPaginationModel? endorsementsPagination;
  GlobalPaginationModel? endorsedPagination;
  GlobalPaginationModel? volunteersPagination;
  GlobalPaginationModel? volunteeredPagination;

  ProfileStatisticsModel({
    this.followersCount = 0,
    this.followingsCount = 0,
    this.endorsedCount = 0,
    this.endorsementsCount = 0,
    this.volunteersCount = 0,
    this.volunteeredCount = 0,
    this.likesCount = 0,
    this.followers,
    this.followings,
    this.likings,
    this.likers,
    required this.index,
    this.pageId,
    required this.userId,
    this.endorsements,
    this.endorsedListing,
    this.endorsedList,
    this.volunteersListing,
    this.volunteeredListing,
    required this.pageType,
    this.followersPagination,
    this.likersPagination,
    this.likingsPagination,
    this.followingsPagination,
    this.endorsementsPagination,
    this.endorsedPagination,
    this.volunteersPagination,
    this.volunteeredPagination,
    required this.followersScrollController,
    required this.followingsScrollController,
    required this.endorsementsScrollController,
    required this.endorsedScrollController,
    required this.likersScrollController,
    required this.likingsScrollController,
  });
}
