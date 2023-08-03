import 'package:get/get.dart';
import 'package:select_elect/controller/api_controller/auth_api_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/hive_boxes.dart';
import 'package:select_elect/model/global/user_global.dart';

class SplashController extends GetxController implements GetxService {
  Future<bool> userIsLogin() async {
    //Getting Values from Hive DB
    final userModelBox = Boxes.getUserModel();
    final tokenBox = Boxes.getToken();

    UserGlobal? userModel = userModelBox.get(AppTexts.hiveUserModel);
    String? token = tokenBox.get(AppTexts.hiveToken);

    //Setting Values in AuthController
    Get.find<AuthApiController>().changeUserModel(userModel ?? UserGlobal());
    Get.find<AuthApiController>().changeIsLogin(true);
    Get.find<AuthApiController>().changeToken(token ?? "");

    return true;
  }

  Future<bool> guestIsLogin() async {
    await Get.find<AuthApiController>().saveLoginGuestInHive();
    Get.find<AuthApiController>().changeUserModel(UserGlobal());
    Get.find<AuthApiController>().changeIsLogin(false);
    Get.find<AuthApiController>().changeIsGuest(true);
    Get.find<AuthApiController>().changeToken("");
    return true;
  }

  bool userIsNotLogin() {
    //Setting Values in AuthController
    Get.find<AuthApiController>().changeUserModel(UserGlobal());
    Get.find<AuthApiController>().changeIsLogin(false);
    Get.find<AuthApiController>().changeToken("");

    return true;
  }
}
