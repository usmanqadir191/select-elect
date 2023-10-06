import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/volunteerable_model.dart';

class LocalEndorsementModel {
  VolunteerAbleModel? endorseAbleModel = VolunteerAbleModel();
  PageTypeEnums? pageTypeEnums;
  String? message;

  LocalEndorsementModel(
      {this.endorseAbleModel,
      this.message,
      this.pageTypeEnums = PageTypeEnums.Politician});
}
