import 'package:select_elect/model/global/global_county_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/model/global/page.dart';

class GlobalPartyDetailModel {
  GlobalPartyDetailModel({
    this.id,
    this.name,
    this.partisanship = 0,
    this.isUnionShop,
    this.level,
    this.partyAffiliationId,
    this.state,
    this.county,
    this.type,
    this.ideologyId,
    this.missionStatement,
    this.manifesto,
    this.page,
  });

  GlobalPartyDetailModel.fromJson(dynamic json) {
    id = json['id'];
    isUnionShop = json['is_union_shop'] ?? 0;
    name = json['name'];
    level = json['level_id'] != null
        ? GlobalPartyLevelModel.fromJson(json['level_id'])
        : null;
    partyAffiliationId = json['party_affiliation_id'];
    state = json['state_id'] != null && json['state_id'].runtimeType != int
        ? GlobalStateModel.fromJson(json['state_id'])
        : null;
    stateId = json['state_id'] != null && json['state_id'].runtimeType == int
        ? json['state_id']
        : null;
    cityId = json['city_id'] != null && json['city_id'].runtimeType == int
        ? json['city_id']
        : null;
    county =
        json['county_id'] != null ? GlobalCountyModel.fromJson(json['county_id']) : null;
    ideologyId = json['ideology'];
    if (json['organization_ideology_id'] != null) {
      ideology = GlobalPartyLevelModel.fromJson(json['organization_ideology_id']);
    } else {
      ideology = null;
    }
    if (json['organization_type_id'] != null) {
      type = GlobalPartyLevelModel.fromJson(json['organization_type_id']);
    } else {
      type = null;
    }
    missionStatement = json['mission_statement'];
    partisanship = json['partisanship'] ?? 0;
    manifesto = json['manifesto'];
    page = json['page'] != null ? Page.fromJson(json['page']) : null;
  }

  int? id;
  String? name;
  int? isUnionShop;
  int? partisanship;
  GlobalPartyLevelModel? level;
  dynamic partyAffiliationId;
  GlobalStateModel? state;
  int? stateId;
  int? cityId;
  GlobalCountyModel? county;
  String? ideologyId;
  GlobalPartyLevelModel? ideology;
  GlobalPartyLevelModel? type;
  dynamic missionStatement;
  dynamic manifesto;
  Page? page;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['is_union_shop'] = isUnionShop;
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
    map['ideology'] = ideologyId;
    map['organization_ideology_id'] = ideology?.toJson();
    map['mission_statement'] = missionStatement;
    map['manifesto'] = manifesto;
    if (page != null) {
      map['page'] = page?.toJson();
    }
    return map;
  }
}
