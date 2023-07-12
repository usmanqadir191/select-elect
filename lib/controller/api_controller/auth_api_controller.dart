import 'package:get/get.dart';

class AuthApiController extends GetxController implements GetxService {
  RxBool isGuest = false.obs;

  updateIsGuest(bool value) {
    isGuest.value = value;
    update();
  }
}
