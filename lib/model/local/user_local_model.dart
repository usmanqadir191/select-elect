import 'package:flutter/material.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';

class UserLocalModel {
  int? userId;
  String? firstName,
      lastName,
      email,
      phone,
      password,
      currentPassword,
      confirmPassword,
      dob,
      address,
      gender,
      about,
      signUpBy,
      accessToken,
      accessId;
  String? imagePath;
  GlobalPartyLevelModel? partyAffiliation;
  bool? isAgeFactorChecked, isTermsChecked;
  TextEditingController? addressController;

  UserLocalModel(
      {this.userId,
      this.firstName,
      this.lastName,
      this.email,
      this.phone,
      this.password,
      this.currentPassword,
      this.confirmPassword,
      this.dob,
      this.address,
      this.gender,
      this.about,
      this.signUpBy,
      this.accessToken,
      this.accessId,
      this.imagePath,
      this.isAgeFactorChecked = false,
      this.isTermsChecked = false,
      this.addressController});
}
