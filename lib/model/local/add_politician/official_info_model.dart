import 'package:select_elect/helpers/app_text.dart';

class OfficialInfoModel {
  String? about,
      email,
      dateOfBirth,
      phoneNumber,
      streetAddress,
      gender,
      officialWebsite,
      facebookLink,
      twitterLink,
      linkedinLink,
      youtubeLink;
  bool? isUpdate;

  OfficialInfoModel(
      {this.about,
      this.email,
      this.dateOfBirth,
      this.phoneNumber,
      this.streetAddress,
      this.gender = AppTexts.male,
      this.officialWebsite,
      this.facebookLink,
      this.twitterLink,
      this.linkedinLink,
      this.youtubeLink,
      this.isUpdate = false});
}
