import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class MetaDataRepository extends ApiHelper {
  ///API function to get counties of a state from state id
  ///
  Future<GeneralResponseModel?> getCountiesOfAStateRepo(String stateId,
      {Map<String, dynamic>? queryParams}) async {
    dynamic resultData = await super.get(
        "get counties",
        super.getApiUrls()[getCounties]!.replace(queryParameters: queryParams),
        super.defaultHeader);
    return GeneralResponseModel.fromJson(resultData);
  }

  ///API function to get static config data of the
  ///app like states, levels and party affiliations
  ///
  Future<GeneralResponseModel?> getConfigDataRepo(
      {Map<String, dynamic>? queryParams}) async {
    dynamic resultData = await super.get("get config data",
        super.getApiUrls()[getCounties]!, super.defaultHeader);
    return GeneralResponseModel.fromJson(resultData);
  }
}
