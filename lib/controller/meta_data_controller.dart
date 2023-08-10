import 'package:get/get.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_county_model.dart';
import 'package:select_elect/model/global/global_politician_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';
import 'package:select_elect/repositories/meta_data_repository.dart';
import 'package:select_elect/utils/util.dart';

class MetaDataController extends GetxController implements GetxService {
  ///local objects or variables which which only holds user inputs/interactions with the system
  Rx<int> currentStateId = 0.obs;

  ///global objects or variables which holds get that we are getting from server
  List<GlobalCountyModel> counties = [];

  GlobalPoliticianModel? countyPagination = GlobalPoliticianModel();
  List<GlobalStateModel> states = [];
  List<GlobalStateModel> levels = [];

  ///function to update selected state
  ///
  updateStateId(int stateId) {
    currentStateId.value = stateId;
    update();
  }

  ///get counties from state id API request
  ///
  getCountiesOfAStateRequest(String stateId) async {
    GeneralResponseModel? generalResponseModel =
        await MetaDataRepository().getCountiesOfAStateRepo(stateId);
    if (generalResponseModel?.status?.success == true) {
      counties = List<GlobalCountyModel>.from(generalResponseModel?.data
          .map((e) => GlobalCountyModel.fromJson(e))).toList();
      update();
      update();
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
  }

  ///get counties from state id API request
  ///
  getConfigDataRequest() async {
    GeneralResponseModel? generalResponseModel =
        await MetaDataRepository().getConfigDataRepo();
    if (generalResponseModel?.status?.success == true) {
      update();
    } else if (generalResponseModel?.status?.success == false &&
        (generalResponseModel?.error?.isEmpty ?? true) &&
        generalResponseModel?.status?.message != null) {
    } else {
      Util.showToast(AppTexts.errorTryAGainLater);
    }
  }
}
