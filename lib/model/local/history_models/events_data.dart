import 'package:flutter/cupertino.dart';
import 'package:pull_to_refresh/pull_to_refresh.dart';
import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';

class EventsData {
  int userId;
  int index;
  bool isPublic;
  List<GlobalEventModel>? events;
  GlobalPaginationModel eventsPagination;
  ScrollController eventsScrollController;
  RefreshController eventsRefreshController;

  EventsData({required this.userId,
    required this.index,
    required this.isPublic,
    this.events,
    required this.eventsPagination,
    required this.eventsScrollController,
    required this.eventsRefreshController});
}
