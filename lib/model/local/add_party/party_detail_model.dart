import 'package:flutter/material.dart';
import 'package:select_elect/model/global/global_county_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';

class PartyDetailModel {
  String? partyName,
      about,
      partyPosition,
      spectrum,
      missionStatement,
      address,
      partisanship = "Partisan";
  GlobalPartyLevelModel? ideology;
  GlobalPartyLevelModel? affiliation;
  GlobalStateModel? state;
  GlobalCountyModel? county;
  GlobalPartyLevelModel? partyLevel;
  GlobalPartyLevelModel? partyAffiliation;
  GlobalPartyLevelModel? organizationIdeology;
  GlobalPartyLevelModel? organizationType;
  TextEditingController? addressController;

  PartyDetailModel({
    this.partyName,
    this.affiliation,
    this.partyLevel,
    this.state,
    this.county,
    this.about,
    this.address,
    this.partyPosition,
    this.ideology,
    this.spectrum,
    this.missionStatement,
    this.partisanship = "Partisan",
    this.organizationType,
    this.organizationIdeology,
    this.partyAffiliation,
    this.addressController,
  });
}
