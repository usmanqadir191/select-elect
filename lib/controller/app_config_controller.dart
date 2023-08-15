import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/hive_boxes.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_party_level_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/repositories/app_config_repository.dart';
import 'package:select_elect/utils/util.dart';

class AppConfigController extends GetxController implements GetxService {
  ///local objects or variables which only holds user inputs/interactions with the system
  Rx<int> currentStateId = 0.obs;

  ///global objects or variables which holds get that we are getting from server
  List<GlobalPartyLevelModel> organizationIdeology = [];
  List<GlobalStateModel> states = [];
  List<GlobalPartyLevelModel> organizationTypes = [];
  List<GlobalPartyLevelModel> levels = [];

  ///function to update selected state
  ///
  updateStateId(int stateId) {
    currentStateId.value = stateId;
    update();
  }

  ///get counties from state id API request
  ///
  getConfigDataRequest() async {
    log("in config function");
    GeneralResponseModel? generalResponseModel =
        await AppConfigRepository().getConfigDataRepo();
    if (generalResponseModel?.status?.success == true) {
      final appConfigBox = Boxes.getConfig();
      appConfigBox.put(AppTexts.appConfig, generalResponseModel?.data);
      levels = List<GlobalPartyLevelModel>.from(generalResponseModel!
          .data['levels']
          .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
      organizationIdeology = List<GlobalPartyLevelModel>.from(
          generalResponseModel.data['organizationIdeology']
              .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
      organizationTypes = List<GlobalPartyLevelModel>.from(generalResponseModel
          .data['organizationTypes']
          .map((e) => GlobalPartyLevelModel.fromJson(e))).toList();
      states = List<GlobalStateModel>.from(generalResponseModel.data['states']
          .map((e) => GlobalStateModel.fromJson(e))).toList();
      update();
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
  }
}
