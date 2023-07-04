import 'package:get/get.dart';

class DashboardController extends GetxController implements GetxService {
  RxInt currentIndex = 0.obs;
  RxBool isLoading = false.obs;
  RxBool foregroundNotificationListenerCalled = false.obs;

  updateCurrentIndex(int value) {
    currentIndex.value = value;
    update();
  }

  updateIsLoading(bool value) {
    isLoading.value = value;
    update();
  }

  updateForegroundNotificationListenerCalled(bool value) {
    foregroundNotificationListenerCalled.value = value;
    update();
  }
}
