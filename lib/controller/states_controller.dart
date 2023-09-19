import 'package:flutter/cupertino.dart';
import 'package:get/get.dart';
import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/model/local/add_politician/political_exp_model.dart';
import 'package:select_elect/model/local/endorsement_model.dart';
import 'package:select_elect/model/local/volunteer_model.dart';
import 'package:select_elect/model/local/volunteerable_model.dart';

class StatesController extends GetxController {
  GlobalKey<FormState> statesFormKey = GlobalKey();
  LocalVolunteerModel? localVolunteerModel = LocalVolunteerModel();
  LocalEndorsementModel? localEndorsementModel = LocalEndorsementModel();
  List<GlobalPoliticianModel>? myPoliticians;
  List<GlobalVendorModel>? myParties;
  List<GlobalVendorModel>? pyOrganizations;
  List<GlobalVendorModel>? myVendors;

  ///data assignment of user whom we are volunteering
  ///
  localEndorsementSetter(int id, String partyName, String displayName,
      String profileImage, PoliticalExperienceModel politicalExperienceModel) {
    localEndorsementModel?.endorseAbleModel = VolunteerAbleModel();
    localEndorsementModel?.endorseAbleModel?.id = id;
    localEndorsementModel?.endorseAbleModel?.partyName = partyName;
    localEndorsementModel?.endorseAbleModel?.displayName = displayName;
    localEndorsementModel?.endorseAbleModel?.profileImage = profileImage;
    localEndorsementModel?.endorseAbleModel?.currentOrLastPosition =
        politicalExperienceModel;
    update();
  }

  ///data assignment of user whom we are volunteering
  ///
  localVolunteerSetter(int id, String partyName, String displayName,
      String profileImage, PoliticalExperienceModel politicalExperienceModel) {
    localVolunteerModel?.volunteerAbleModel = VolunteerAbleModel();
    localVolunteerModel?.volunteerAbleModel?.id = id;
    localVolunteerModel?.volunteerAbleModel?.partyName = partyName;
    localVolunteerModel?.volunteerAbleModel?.displayName = displayName;
    localVolunteerModel?.volunteerAbleModel?.profileImage = profileImage;
    localVolunteerModel?.volunteerAbleModel?.currentOrLastPosition =
        politicalExperienceModel;
    update();
  }
}
