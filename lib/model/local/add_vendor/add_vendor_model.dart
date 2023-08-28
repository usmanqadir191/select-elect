import 'dart:io';

import 'package:select_elect/model/local/add_party/party_contact_info_model.dart';
import 'package:select_elect/model/local/add_vendor/vendor_detail_model.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';

class AddVendorModel {
  int? selectedVendorId;
  VendorDetailModel? vendorDetailModel;
  PartyContactInfoModel? vendorContactInfo;
  File? manifesto;
  VerificationModel? verificationModel;
  bool? is18YearsOld;
  bool? isAmericanCitizen;
  File? coverPhoto;
  File? profilePhoto;

  AddVendorModel(
      {this.vendorDetailModel,
      this.vendorContactInfo,
      this.manifesto,
      this.profilePhoto,
      this.coverPhoto,
      this.verificationModel,
      this.is18YearsOld = false,
      this.isAmericanCitizen = false});
}
