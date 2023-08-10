import 'package:get/get.dart';

class NotificationController extends GetxController {
  RxInt selectedNotificationFilter = 0.obs;

  updateSelectedNotificationFilter(int value) {
    selectedNotificationFilter.value = value;
    update();
  }
}
