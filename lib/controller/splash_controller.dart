import 'package:get/get.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/helpers/hive_boxes.dart';
import 'package:select_elect/model/global/user_global.dart';

class SplashController extends GetxController implements GetxService {
  Future<bool> userIsLogin() async {
    //Getting Values from Hive DB
    final userModelBox = Boxes.getUserModel();
    final tokenBox = Boxes.getToken();

    UserGlobal? userModel = userModelBox.get(AppTexts.hiveUserModel);
    String? token = await tokenBox.get(AppTexts.hiveToken);

    //Setting Values in AuthController
    Get.find<UserController>().changeUserModel(userModel ?? UserGlobal());
    Get.find<UserController>().changeIsLogin(true);
    Get.find<UserController>().changeToken(token ?? "");
    return true;
  }

  Future<bool> guestIsLogin() async {
    await Get.find<UserController>().saveLoginGuestInHive();
    Get.find<UserController>().changeUserModel(UserGlobal());
    Get.find<UserController>().changeIsLogin(false);
    Get.find<UserController>().changeIsGuest(true);
    Get.find<UserController>().changeToken("");
    return true;
  }

  bool userIsNotLogin() {
    //Setting Values in AuthController
    Get.find<UserController>().changeUserModel(UserGlobal());
    Get.find<UserController>().changeIsLogin(false);
    Get.find<UserController>().changeToken("");
    return true;
  }
}
