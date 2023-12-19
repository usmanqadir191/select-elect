import 'package:select_elect/model/global/event_models/global_event_model.dart';
import 'package:select_elect/model/global/page.dart';
import 'package:select_elect/model/global/user_global.dart';

class DiscoverEventModel {
  Page? page;
  GlobalEventModel? eventModel;
  UserGlobal? userGlobal;

  DiscoverEventModel({
    this.page,
    this.eventModel,
    this.userGlobal,
  });

  DiscoverEventModel.fromJson(dynamic json) {
    page = json != null ? Page.fromJson(json) : null;
    eventModel = json['pageable'] != null ? GlobalEventModel.fromJson(json['pageable']) : null;
    userGlobal = json['user'] != null ? UserGlobal.fromJson(json['user']) : null;
  }
}
