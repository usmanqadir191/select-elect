import 'package:select_elect/model/global/global_politician_model.dart';

class Candidates {
  Candidates({
    this.id,
    this.userId,
    this.electionYear,
    this.electionTypeId,
    this.stateId,
    this.countyId,
    this.positionId,
    this.politicianDetail,
    this.partyAffiliationId,
  });

  Candidates.fromJson(dynamic json) {
    id = json['id'];
    userId = json['user_id'];
    electionYear = json['election_year'];
    electionTypeId = json['election_type_id'];
    stateId = json['state_id'];
    countyId = json['county_id'];
    positionId = json['position_id'];
    politicianDetail = json['politician_detail'] != null
        ? GlobalPoliticianModel.fromJson(json['politician_detail'])
        : null;
    partyAffiliationId = json['party_affiliation_id'];
  }

  int? id;
  int? userId;
  String? electionYear;
  int? electionTypeId;
  int? stateId;
  dynamic countyId;
  int? positionId;
  GlobalPoliticianModel? politicianDetail;
  int? partyAffiliationId;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['election_year'] = electionYear;
    map['election_type_id'] = electionTypeId;
    map['state_id'] = stateId;
    map['county_id'] = countyId;
    map['position_id'] = positionId;
    map['politician_detail'] = politicianDetail;
    map['party_affiliation_id'] = partyAffiliationId;
    return map;
  }
}
