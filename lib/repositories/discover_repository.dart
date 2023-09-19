import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/model/global/general_response_model.dart';

class DiscoverRepository extends ApiHelper {
  ///function to get discover data
  Future<GeneralResponseModel?>? getDiscoverData(
      Map<String, dynamic> params) async {
    try {
      dynamic resultData = await super.get(
          "discover",
          super.getApiUrls()[discover]!.replace(queryParameters: params),
          Get.find<UserController>().token.isNotEmpty
              ? super.getAuthHeader()
              : super.defaultHeader);
      log(resultData.toString());
      return GeneralResponseModel.fromJson(resultData);
    } catch (e) {
      log("Exception in discover api => ${e.toString()}");
      return null;
    }
  }
}
