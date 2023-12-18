import 'dart:io';

import 'package:select_elect/model/local/add_party/party_contact_info_model.dart';
import 'package:select_elect/model/local/add_politician/verification_model.dart';
import 'package:select_elect/model/local/add_vendor/vendor_detail_model.dart';

class AddVendorModel {
  int? selectedVendorId;
  VendorDetailModel? vendorDetailModel;
  PartyContactInfoModel? vendorContactInfo;
  File? manifesto;
  VerificationModel? verificationModel;

  File? coverPhoto;
  File? profilePhoto;

  AddVendorModel({
    this.vendorDetailModel,
    this.vendorContactInfo,
    this.manifesto,
    this.profilePhoto,
    this.coverPhoto,
    this.verificationModel,
  });
}
