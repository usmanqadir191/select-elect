import 'package:select_elect/model/local/volunteerable_model.dart';

class LocalVolunteerModel {
  String? firstName;
  String? lastName;
  String? email;
  String? phoneNumber;
  List<String>? volunteerType;
  VolunteerAbleModel? volunteerAbleModel = VolunteerAbleModel();
  String? message;

  LocalVolunteerModel(
      {this.firstName,
      this.lastName,
      this.email,
      this.phoneNumber,
      this.volunteerType,
      this.volunteerAbleModel,
      this.message});
}
