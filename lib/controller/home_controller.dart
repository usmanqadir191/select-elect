import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/model/local/ballot_result_model.dart';

class HomeController extends GetxController {
  late TabController tabController;
  RxBool isClose = false.obs;
  RxInt ballotResultSelectIndex = 0.obs;
  RxInt ballotResultCompareIndexOne = 0.obs;
  RxInt ballotResultCompareIndexTwo = 0.obs;
  RxBool showCompare = false.obs;
  RxList<String> compareList = <String>[].obs;

  @override
  Future<void> onInit() async {
    super.onInit();
  }

  closeMsg(bool value) {
    isClose.value = value;
    update();
  }

  updateBallotResultSelectedIndex(int value) {
    ballotResultSelectIndex.value = value;
    update();
  }

  updateBallotCompareIndexOne(int value) {
    ballotResultCompareIndexOne.value = value;
    update();
  }

  updateBallotCompareIndexTwo(int value) {
    ballotResultCompareIndexTwo.value = value;
    update();
  }

  updateIsOpen(bool value, int index) {
    resultList[index].isOpen = value;
    update();
  }

  updateShowCompare(bool value) {
    showCompare.value = value;
    update();
  }
}
