import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_position.dart';
import 'package:select_elect/model/global/global_state_model.dart';

class PoliticalExperienceModel {
  int? id;
  int? userId;
  bool? isUpdate;
  String? startYear;
  String? endYear;
  int? electionYear;
  bool? wasElected;
  dynamic stateId;
  GlobalStateModel? state;
  int? partyAffiliationId;
  GlobalPartyLevelModel? partyAffiliation;
  dynamic positionName;
  GlobalPosition? position;
  GlobalPartyLevelModel? typeOfElection;
  int? electionTypeId;

  PoliticalExperienceModel(
      {this.id,
      this.userId,
      this.isUpdate,
      this.startYear,
      this.endYear,
      this.electionYear,
      this.wasElected = false,
      this.stateId,
      this.state,
      this.partyAffiliationId,
      this.partyAffiliation,
      this.positionName,
      this.position,
      this.electionTypeId,
      this.typeOfElection});

  PoliticalExperienceModel.fromJson(dynamic json) {
    id = json['id'] != null ? int.parse(json['id'].toString()) : null;
    userId =
        json['user_id'] != null ? int.parse(json['user_id'].toString()) : null;
    startYear = json['start_year'];

    endYear = json['end_year'];
    stateId = json['state_id'] != null
        ? int.parse(json['state_id'].toString())
        : null;
    wasElected = json['is_elected'].toString() == "1" ? true : false;
    electionTypeId = json['election_type_id'] != null
        ? int.parse(json['election_type_id'].toString())
        : null;
    positionName = json['position_name'];
    if (json['position'] != null) {
      position = GlobalPosition.fromJson(json['position']);
    }
    partyAffiliationId = json['party_affiliation_id'] != null
        ? int.parse(json['party_affiliation_id'].toString())
        : null;
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['user_id'] = userId;
    map['start_year'] = startYear;
    map['end_year'] = endYear;
    map['state_id'] = stateId;
    map['is_elected'] = wasElected == true ? 1 : 0;
    map['election_type_id'] = electionTypeId;
    map['position_name'] = positionName;
    map['position'] = position?.toJson();
    map['party_affiliation_id'] = partyAffiliationId;
    return map;
  }
}
