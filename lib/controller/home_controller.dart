import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/model/local/ballot_result_model.dart';
import 'package:select_elect/model/local/create_post_model.dart';
import 'package:select_elect/model/local/user_model.dart';
import 'package:select_elect/utils/extra_function.dart';

class HomeController extends GetxController with GetSingleTickerProviderStateMixin {
  late TabController tabController;
  late TabController postInfoTabController;
  ScrollController? scrollController = ScrollController();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();

  RxBool isClose = false.obs;
  RxBool isProfileScroll = false.obs;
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
  RxBool isAboutOpen = true.obs;
  RxBool isInfoOPen = true.obs;
  RxBool isPersonalInfoOpen = true.obs;
  RxBool isSocialOpen = true.obs;
  RxBool isUserEngageOpen = true.obs;
  RxBool isPoliticalOpen = true.obs;
  RxBool isEducationOpen = true.obs;
  RxBool isVolunteerOpen = true.obs;
  RxBool isPoliticalExOpen = true.obs;
  RxBool isPersonalExOpen = true.obs;
  RxBool isPositionOPen = true.obs;
  RxString selectType1 = "".obs;
  RxString selectType2 = "".obs;
  RxString selectedEndorseType = "Me".obs;
  RxString selectedEndorseGroup = "".obs;
  RxList<String> selectedVolunteerType = <String>[].obs;
  RxString filterState = "".obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    tabController = TabController(length: 4, vsync: this);
    scrollController!.addListener(() {
      if (scrollController!.position.userScrollDirection ==
          ScrollDirection.forward) {
        isProfileScroll.value = false;
        update();
      }
      if (scrollController!.position.userScrollDirection ==
          ScrollDirection.reverse) {
        isProfileScroll.value = true;
        update();
      }
    });
  }

  closeHomePopUp(bool value) {
    isClose.value = value;
    update(["close_home_pop"]);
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

  addedSelectedImagesToPostModel(List<XFile> files) {
    createPostModel.value.postMedia ??= [];
    createPostModel.value.postMedia!.addAll(files);
    update();
  }

  @override
  void dispose() {
    pageController.dispose();
    postInfoTabController.dispose();
    super.dispose();
  }

  updateProfileScroll(bool va) {
    isProfileScroll.value = va;
    update();
  }

  updateSelectedType1(String value) {
    selectType1.value = value;
    update();
  }

  updateSelectedType2(String value) {
    selectType2.value = value;
    update();
  }

  updateSelectEndorsingType(String value) {
    selectedEndorseType.value = value;
    update();
  }

  updateSelectEndorsingTypeGroup(String value) {
    selectedEndorseGroup.value = value;
    update();
  }

  updateStatInfoTab(int index) {
    tabController.index = index;
    update();
  }
}
