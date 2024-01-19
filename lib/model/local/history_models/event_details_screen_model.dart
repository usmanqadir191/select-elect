import 'package:flutter/cupertino.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/timeline_models/global_timeline_model.dart';

class EventDetailsScreenModel {
  int userId;
  int eventId;
  int index;
  GlobalEventModel? eventDetails;
  List<GlobalTimelineModel>? eventTimeline;
  ScrollController timelineScrollController;
  GlobalPaginationModel timelinePagination;

  EventDetailsScreenModel(
      {required this.userId,
      required this.eventId,
      required this.index,
      required this.timelineScrollController,
      this.eventTimeline,
      required this.timelinePagination});
}
