import 'package:select_elect/model/global/global_county_model.dart';

class GlobalStateModel {
  GlobalStateModel({
    this.id,
    this.state,
    this.stateCode,
    this.stateCounties,
  });

  GlobalStateModel.fromJson(dynamic json) {
    id = json['id'];
    state = json['state'];
    stateCode = json['state_code'];
    if (json['state_counties'] != null || json['counties'] != null) {
      stateCounties = [];
      if (json['state_counties'] != null) {
        json['state_counties'].forEach((v) {
          stateCounties?.add(GlobalCountyModel.fromJson(v));
        });
      }
      if (json['counties'] != null) {
        json['counties'].forEach((v) {
          stateCounties?.add(GlobalCountyModel.fromJson(v));
        });
      }
    }
  }

  int? id;
  String? state;
  String? stateCode;
  List<GlobalCountyModel>? stateCounties;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['state'] = state;
    map['state_code'] = stateCode;
    if (stateCounties != null) {
      map['state_counties'] = stateCounties?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
