import 'package:select_elect/helpers/enums.dart';
import 'package:select_elect/model/local/volunteerable_model.dart';

class LocalVolunteerModel {
  String? firstName, lastName, email, phoneNumber, message;
  bool? isOtherSelected = false, isUpdate = false;
  String? otherVolunteerType;
  List<dynamic>? volunteerType;
  PageTypeEnums? pageTypeEnums;
  VolunteerAbleModel? volunteerAbleModel = VolunteerAbleModel();

  LocalVolunteerModel(
      {this.firstName,
      this.lastName,
      this.email,
      this.phoneNumber,
      this.isOtherSelected = false,
      this.isUpdate = false,
      this.otherVolunteerType,
      this.volunteerType,
      this.volunteerAbleModel,
      this.pageTypeEnums = PageTypeEnums.Politician,
      this.message});
}
