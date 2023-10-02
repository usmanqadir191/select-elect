import 'package:select_elect/model/local/volunteerable_model.dart';

class LocalVolunteerModel {
  String? firstName, lastName, email, phoneNumber, message;
  bool? isOtherSelected = false;
  String? otherVolunteerType;
  List<String>? volunteerType;
  VolunteerAbleModel? volunteerAbleModel = VolunteerAbleModel();

  LocalVolunteerModel(
      {this.firstName,
      this.lastName,
      this.email,
      this.phoneNumber,
      this.isOtherSelected = false,
      this.otherVolunteerType,
      this.volunteerType,
      this.volunteerAbleModel,
      this.message});
}
