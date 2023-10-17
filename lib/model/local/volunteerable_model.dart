import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';

class VolunteerAbleModel {
  int? id, pageId;
  String? partyName, displayName;
  String? profileImage;
  PageTypeEnums? pageTypeEnums;
  PoliticalExperienceModel? currentOrLastPosition;

  VolunteerAbleModel(
      {this.id,
      this.pageId,
      this.partyName,
      this.displayName,
      this.profileImage,
      this.pageTypeEnums = PageTypeEnums.Politician,
      this.currentOrLastPosition});
}
