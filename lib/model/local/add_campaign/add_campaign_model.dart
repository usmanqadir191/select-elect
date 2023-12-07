import 'dart:io';

import 'package:select_elect/model/local/add_campaign/campaign_detail_md.dart';

class AddCampaignModel {
  CampaignDetailMD campaignDetailMD = CampaignDetailMD();
  bool? is18YearsOld;
  bool? isAmericanCitizen;
  File? coverPhoto;
  File? profilePhoto;

  AddCampaignModel(
      {required this.campaignDetailMD,
      this.profilePhoto,
      this.coverPhoto,
      this.is18YearsOld = false,
      this.isAmericanCitizen = false});
}
