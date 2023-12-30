import 'package:flutter/cupertino.dart';
import 'package:select_elect/model/global/global_issue_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';

class IssueDetailHistoryModel {
  int index;
  bool? isDescriptionExpended;
  GlobalIssueModel? issueDetails;
  List<GlobalTimelineModel>? issueTimeline;
  ScrollController issueTimelineScrollCon = ScrollController();
  GlobalPaginationModel issueTimelinePagination = GlobalPaginationModel();

  IssueDetailHistoryModel({
    required this.index,
    this.isDescriptionExpended = false,
    this.issueDetails,
    this.issueTimeline,
    required this.issueTimelineScrollCon,
    required this.issueTimelinePagination,
  });
}
