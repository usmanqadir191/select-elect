import 'dart:io';
import 'package:select_elect/model/local/add_issue/issue_detail_model.dart';
import 'package:select_elect/screens/politicians/add_a_politician/verification_model.dart';

class AddIssueModel {
  IssueDetailModel? issueDetailModel;
  VerificationModel? verificationModel;
  bool? is18YearsOld;
  bool? isAmericanCitizen;
  File? coverPhoto;
  File? profilePhoto;

  AddIssueModel(
      {this.issueDetailModel,
      this.profilePhoto,
      this.coverPhoto,
      this.verificationModel,
      this.is18YearsOld = false,
      this.isAmericanCitizen = false});
}
