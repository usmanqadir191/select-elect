import 'package:select_elect/model/global/global_county_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/model/global/page.dart';

class GlobalPartyDetailModel {
  GlobalPartyDetailModel({
    this.id,
    this.name,
    this.level,
    this.partyAffiliationId,
    this.state,
    this.county,
    this.ideology,
    this.missionStatement,
    this.manifesto,
    this.page,
  });

  GlobalPartyDetailModel.fromJson(dynamic json) {
    id = json['id'];
    name = json['name'];
    level = json['level_id'] != null
        ? GlobalPartyLevelModel.fromJson(json['level_id'])
        : null;
    partyAffiliationId = json['party_affiliation_id'];
    state = json['state_id'] != null
        ? GlobalStateModel.fromJson(json['state_id'])
        : null;
    county = json['county_id'] != null
        ? GlobalCountyModel.fromJson(json['county_id'])
        : null;
    ideology = json['ideology'];
    missionStatement = json['mission_statement'];
    manifesto = json['manifesto'];
    page = json['page'] != null ? Page.fromJson(json['page']) : null;
  }

  int? id;
  String? name;
  GlobalPartyLevelModel? level;
  dynamic partyAffiliationId;
  GlobalStateModel? state;
  GlobalCountyModel? county;
  String? ideology;
  dynamic missionStatement;
  dynamic manifesto;
  Page? page;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['name'] = name;
    if (level != null) {
      map['level_id'] = level?.toJson();
    }
    map['party_affiliation_id'] = partyAffiliationId;
    if (state != null) {
      map['state_id'] = state?.toJson();
    }
    if (county != null) {
      map['county_id'] = county?.toJson();
    }
    map['ideology'] = ideology;
    map['mission_statement'] = missionStatement;
    map['manifesto'] = manifesto;
    if (page != null) {
      map['page'] = page?.toJson();
    }
    return map;
  }
}
