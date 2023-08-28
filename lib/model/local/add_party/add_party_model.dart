import 'dart:io';

import 'package:select_elect/model/local/add_party/party_contact_info_model.dart';
import 'package:select_elect/model/local/add_party/party_detail_model.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';

class AddPartyModel {
  int? currentPartyId;
  PartyDetailModel partyDetails = PartyDetailModel();
  PartyContactInfoModel? partyContactInfo;
  File? manifesto;
  VerificationModel? verificationModel;
  bool? is18YearsOld;
  bool? isAmericanCitizen;
  File? coverPhoto;
  File? profilePhoto;

  AddPartyModel(
      {required this.partyDetails,
      this.partyContactInfo,
      this.manifesto,
      this.profilePhoto,
      this.coverPhoto,
      this.verificationModel,
      this.is18YearsOld = false,
      this.isAmericanCitizen = false});
}
