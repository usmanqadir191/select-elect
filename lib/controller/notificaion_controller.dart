import 'package:get/get.dart';

class NotificationController extends GetxController {
  RxString selectedNotificationFilter = "".obs;
  RxString selectedSortFilter = "".obs;

  updateSelectSortFilter(String value) {
    selectedSortFilter.value = value;
    update();
  }

  updateSelectedNotificationFilter(String value) {
    selectedNotificationFilter.value = value;
    update();
  }

  clearAllFilter() {
    selectedNotificationFilter.value = "";
    selectedSortFilter.value = "";
    update();
  }
}
