import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/global_county_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';

class PartyDetailModel {
  String? partyName,
      affiliation,
      about,
      partyPosition,
      ideology = AppTexts.left,
      spectrum,
      missionStatement,
      address,
      partisanship = "Partisan";
  GlobalStateModel? state;
  GlobalCountyModel? county;
  GlobalPartyLevelModel? partyLevel;
  GlobalPartyLevelModel? partyAffiliation;
  GlobalPartyLevelModel? organizationIdeology;
  GlobalPartyLevelModel? organizationType;

  PartyDetailModel({
    this.partyName,
    this.affiliation,
    this.partyLevel,
    this.state,
    this.county,
    this.about,
    this.address,
    this.partyPosition,
    this.ideology = AppTexts.left,
    this.spectrum,
    this.missionStatement,
    this.partisanship = "Partisan",
    this.organizationType,
    this.organizationIdeology,
    this.partyAffiliation,
  });
}
