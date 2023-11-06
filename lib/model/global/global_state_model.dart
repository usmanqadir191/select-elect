import 'dart:developer';

import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_county_model.dart';

class GlobalStateModel {
  GlobalStateModel({
    this.id,
    this.state,
    this.stateCode,
    this.stateCounties,
    this.stateCities,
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
    if (json['state_cities'] != null) {
      log("hii");
      stateCities = [];
      if (json['state_cities'] != null && json['state_cities'] != []) {
        json['state_cities'].forEach((v) {
          stateCities?.add(GlobalCityModel.fromJson(v));
        });
      }
    }
  }

  int? id;
  String? state;
  String? stateCode;
  List<GlobalCountyModel>? stateCounties;
  List<GlobalCityModel>? stateCities;

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['id'] = id;
    map['state'] = state;
    map['state_code'] = stateCode;
    if (stateCounties != null) {
      map['state_counties'] = stateCounties?.map((v) => v.toJson()).toList();
    }
    if (stateCities != null) {
      map['state_cities'] = stateCities?.map((v) => v.toJson()).toList();
    }
    return map;
  }
}
