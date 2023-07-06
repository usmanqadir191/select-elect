import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/model/local/ballot_result_model.dart';

class HomeController extends GetxController {
  late TabController tabController;
  ScrollController? scrollController = ScrollController();
  RxBool isClose = false.obs;
  RxInt ballotResultSelectIndex = 0.obs;
  int? ballotResultCompareIndexOne;
  int? ballotResultCompareIndexTwo;
  RxBool showCompare = false.obs;
  RxList<String> compareList = <String>[].obs;
  RxBool isSeeMore = false.obs;
  RxBool isAboutOpen = false.obs;
  RxBool isInfoOPen = false.obs;
  RxBool isPersonalInfoOpen = false.obs;
  RxBool isSocialOpen = false.obs;
  RxBool isUserEngageOpen = false.obs;
  RxBool isPositionOPen = false.obs;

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
    ballotResultCompareIndexOne = value;
    update();
  }

  updateBallotCompareIndexTwo(int value) {
    ballotResultCompareIndexTwo = value;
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

  updatePoliticianAboutSeeMore() {
    isSeeMore.value = !isSeeMore.value;
    update();
  }
}
