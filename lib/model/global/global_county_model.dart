import 'package:select_elect/model/global/global_state_model.dart';

class GlobalCountyModel {
  GlobalCountyModel({
    this.id,
    this.countyName,
    this.countyDivisionId,
    this.stateId,
    this.state,
  });

  GlobalCountyModel.fromJson(dynamic json) {
    id = json['id'];
    countyName = json['county_name'];
    countyDivisionId = json['county_division_id'];
    stateId = json['state_id'];
    state =
        json['state'] != null ? GlobalStateModel.fromJson(json['state']) : null;
  }

  int? id;
  String? countyName;
  dynamic countyDivisionId;
  int? stateId;
  GlobalStateModel? state;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['county_name'] = countyName;
    map['county_division_id'] = countyDivisionId;
    map['state_id'] = stateId;
    if (state != null) {
      map['state'] = state?.toJson();
    }
    return map;
  }
}
