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
  List<UserGlobal>? followers;
  List<UserGlobal>? followings;
  List<Follower>? likings;
  List<Follower>? likers;
  List<EndorsementModel>? endorsements;

  // List<Endorsement>? endorsementList;
  List<EndorsedModel>? endorsedListing;
  List<EndorsementModel>? endorsedList;
  List<GlobalVolunteers>? volunteersListing;
  List<volunteered.GlobalVolunteeredModel>? volunteeredListing;
  int? userId;
  int? pageId;
  PageTypeEnums pageType;
  GlobalPaginationModel? followersPagination = GlobalPaginationModel();
  GlobalPaginationModel? likersPagination = GlobalPaginationModel();
  GlobalPaginationModel? likingsPagination = GlobalPaginationModel();
  GlobalPaginationModel? followingsPagination = GlobalPaginationModel();
  GlobalPaginationModel? endorsementsPagination = GlobalPaginationModel();
  GlobalPaginationModel? endorsedPagination = GlobalPaginationModel();
  GlobalPaginationModel? volunteersPagination = GlobalPaginationModel();
  GlobalPaginationModel? volunteeredPagination = GlobalPaginationModel();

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
  });
}
