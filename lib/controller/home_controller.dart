import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/model/local/ballot_result_model.dart';
import 'package:select_elect/model/local/create_post_model.dart';
import 'package:select_elect/model/local/user_model.dart';

class HomeController extends GetxController {
  late TabController tabController;
  late TabController postInfoTabController;
  ScrollController? scrollController = ScrollController();
  RxBool isClose = false.obs;
  RxInt ballotResultSelectIndex = 0.obs;
  int? ballotResultCompareIndexOne;
  int? ballotResultCompareIndexTwo;
  RxBool showCompare = false.obs;
  RxList<String> compareList = <String>[].obs;
  RxInt currentPage = 0.obs;
  RxInt postInfoCurrentTab = 0.obs;
  Rx<CreatePostModel> createPostModel = CreatePostModel().obs;
  Rx<UserModel> userLocaleModel = UserModel().obs;
  final pageController = PageController(
    initialPage: 0,
  );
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

  ///on page view change function
  ///
  onPageViewChange(int page) {
    currentPage.value = page;
    update();
  }

  ///on post info tab change function
  ///
  onPostInfoTabChange(int page) {
    postInfoCurrentTab.value = page;
    update();
  }

  ///change post privacy
  ///
  changePostPrivacyFunction(bool value) {
    createPostModel.value.isPublic = value;
    update();
  }

  ///update user locale model
  ///
  updateUserLocaleModel(UserModel userModel) {
    userLocaleModel.value = userModel;
    update();
  }

  @override
  void dispose() {
    pageController.dispose();
    postInfoTabController.dispose();
    super.dispose();
  }
}
