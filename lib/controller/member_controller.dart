import 'package:get/get.dart';

class MemberController extends GetxController {
  RxBool isMemberActive = false.obs;

  updateIsMemberActive(bool val) {
    isMemberActive.value = val;
    update();
  }
}
