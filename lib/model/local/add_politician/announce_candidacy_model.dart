import 'package:select_elect/model/global/global_county_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';

class AnnounceCandidacyModel {
  AnnounceCandidacyModel({
    this.id,
    this.userId,
    this.electionYear,
    this.positionLevelId,
    this.positionLevel,
    this.stateId,
    this.state,
    this.countyId,
    this.county,
    this.positionName,
    this.position,
    this.positionId,
    this.partyAffiliationId,
    this.partyAffiliation,
  });

  AnnounceCandidacyModel.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    electionYear = json['election_year'];
    positionLevelId = json['election_type_id'];
    stateId = json['state_id'];
    countyId = json['county_id'];
    positionId = json['position_id'];
    positionName = json['position_name'];
    if (json['position'] != null) {
      position = GlobalPartyLevelModel.fromJson(json['position']);
    }
    partyAffiliationId = json['party_affiliation_id'];
  }

  int? id;
  int? userId;
  String? electionYear;
  int? positionLevelId;
  GlobalPartyLevelModel? positionLevel;
  int? stateId;
  GlobalStateModel? state;
  int? countyId;
  GlobalCountyModel? county;
  String? positionName;
  int? positionId;
  GlobalPartyLevelModel? position;
  int? partyAffiliationId;
  GlobalPartyLevelModel? partyAffiliation;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['election_year'] = electionYear;
    map['election_type_id'] = positionLevelId;
    map['state_id'] = stateId;
    map['county_id'] = countyId;
    map['position_name'] = positionName;
    map['position_id'] = positionId;
    map['position'] = position?.toJson();
    map['party_affiliation_id'] = partyAffiliationId;
    return map;
  }
}
