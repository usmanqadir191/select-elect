import 'package:flutter/material.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/global/user_global.dart';

class UserProfileDetailModel {
  bool isPublicView = false;
  bool isProfileLocked = false;
  UserGlobal? userGlobal;
  int index;
  ScrollController profileScrollController = ScrollController();
  ScrollController mediaScrollController = ScrollController();
  ScrollController timelineScrollController = ScrollController();
  bool isSeeMoreAbout = false;
  bool isProfileScroll = false;
  GlobalPaginationModel? timelinePagination = GlobalPaginationModel();
  GlobalPaginationModel? mediaPagination = GlobalPaginationModel();
  List<GlobalTimelineModel>? timelineListing;
  List<PostMedia>? mediaListing;

  UserProfileDetailModel(
      {required this.isPublicView,
      required this.isProfileLocked,
      this.userGlobal,
      required this.index,
      required this.profileScrollController,
      required this.mediaScrollController,
      required this.timelineScrollController,
      required this.isSeeMoreAbout,
      required this.isProfileScroll,
      this.timelinePagination,
      this.mediaPagination,
      this.mediaListing,
      this.timelineListing});
}
