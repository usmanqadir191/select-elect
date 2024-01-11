import 'package:flutter/material.dart';

class PartyContactInfoModel {
  String? officialWebsite, fbLink, twitterLink, linkedinLink, ytLink, address;
  List<String>? emails, phone;
  TextEditingController? textController;

  PartyContactInfoModel(
      {this.officialWebsite,
      this.fbLink,
      this.twitterLink,
      this.address,
      this.linkedinLink,
      this.ytLink,
      this.emails,
      this.phone,
      this.textController});
}
