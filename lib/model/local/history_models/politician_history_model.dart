import 'package:flutter/material.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';

class PoliticianHistoryModel {
  GlobalPoliticianModel politicianDetailModel;
  PoliticalExperienceModel currentPositionModel;
  ScrollController profileScrollController = ScrollController();
  ScrollController timelineScrollController = ScrollController();
  GlobalPaginationModel? timelinePagination = GlobalPaginationModel();
  List<GlobalTimelineModel>? timelineListing;
  bool isSeeMoreAbout = false;
  bool isProfileScroll = false;
  bool isPublicView = false;
  int index;
  int? userId;
  int? pageId;
  int? politicianId;

  PoliticianHistoryModel({
    required this.politicianDetailModel,
    required this.currentPositionModel,
    required this.profileScrollController,
    required this.timelineScrollController,
    this.timelineListing,
    this.timelinePagination,
    required this.isSeeMoreAbout,
    required this.isPublicView,
    required this.isProfileScroll,
    required this.index,
    this.userId,
    this.pageId,
    this.politicianId,
  });
}
