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
      missionStatement;
  GlobalStateModel? state;
  GlobalCountyModel? county;
  GlobalPartyLevelModel? partyLevel;

  PartyDetailModel({
    this.partyName,
    this.affiliation,
    this.partyLevel,
    this.state,
    this.county,
    this.about,
    this.partyPosition,
    this.ideology = AppTexts.left,
    this.spectrum,
    this.missionStatement,
  });
}
