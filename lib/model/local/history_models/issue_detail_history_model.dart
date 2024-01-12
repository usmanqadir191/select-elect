import 'package:flutter/cupertino.dart';
import 'package:select_elect/model/global/global_issue_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';

class IssueDetailHistoryModel {
  int index;
  bool? isDescriptionExpended;
  GlobalIssueModel? issueDetails;
  List<GlobalTimelineModel>? issueTimeline;
  int? postFilterIndex;
  ScrollController issueTimelineScrollCon = ScrollController();
  GlobalPaginationModel issueTimelinePagination = GlobalPaginationModel();

  IssueDetailHistoryModel({
    required this.index,
    this.isDescriptionExpended = false,
    this.issueDetails,
    this.issueTimeline,
    this.postFilterIndex,
    required this.issueTimelineScrollCon,
    required this.issueTimelinePagination,
  });
}
