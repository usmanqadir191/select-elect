import 'package:flutter/material.dart';
import 'package:get/get.dart';

class IssuesController extends GetxController with GetSingleTickerProviderStateMixin {
  RxInt selectIssueFilter = 0.obs;
  RxInt currentStep = 1.obs;
  TabController? tabController;
  ScrollController? scrollController = ScrollController();

  @override
  void onInit() {
    tabController = TabController(length: 2, vsync: this);

    super.onInit();
  }

  updateSelectIssueFilter(int val) {
    selectIssueFilter.value = val;
    update();
  }

  updateStatInfoTab(int index) {
    tabController!.index = index;
    update();
  }
}
