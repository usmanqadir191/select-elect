import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class AppConfigRepository extends ApiHelper {
  ///API function to get static config data of the
  ///app like states, levels and party affiliations
  ///
  Future<GeneralResponseModel?> getConfigDataRepo(
      {Map<String, dynamic>? queryParams}) async {
    dynamic resultData = await super
        .get("app config", super.getApiUrls()[appConfig]!, super.defaultHeader);
    return GeneralResponseModel.fromJson(resultData);
  }
}
