import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/find_your_ballot/find_your_ballot.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/local/ballot_result_model.dart';
import 'package:select_elect/model/local/create_post_model.dart';
import 'package:select_elect/model/local/user_local_model.dart';
import 'package:select_elect/repositories/home_repository.dart';
import 'package:select_elect/utils/extra_function.dart';
import 'package:select_elect/utils/util.dart';

class HomeController extends GetxController
    with GetSingleTickerProviderStateMixin
    implements GetxService {
  late TabController tabController;
  late TabController postInfoTabController;
  ScrollController? scrollController = ScrollController();
  final GlobalKey<ScaffoldState> scaffoldKey = GlobalKey<ScaffoldState>();
  final GlobalKey<FormState> formKey = GlobalKey();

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
  Rx<UserLocalModel> userLocaleModel = UserLocalModel().obs;
  RxString findYourBallotAddress = "".obs;
  String? findYourBallotYear;

  final pageController = PageController(
    initialPage: 0,
  );
  RxBool isSeeMore = false.obs;
  RxBool isSocialOpen = true.obs;
  RxBool comparePoliticianDetailCo = true.obs;
  RxBool positionOnIssueCo = true.obs;
  RxBool politicalExperienceCo = true.obs;
  RxBool volunteerWorkCo = true.obs;
  RxBool educationCo = true.obs;
  RxBool isPositionOPen = true.obs;
  RxString selectType1 = "".obs;
  RxString selectType2 = "".obs;
  RxString selectedEndorseType = "Me".obs;
  RxString selectedEndorseGroup = "".obs;
  RxList<String> selectedVolunteerType = <String>[].obs;
  RxString filterState = "".obs;
  RxInt selectedEndorseIndex = 0.obs;

  ////scrolling controllers
  ///
  ScrollController findYourBallotListingController = ScrollController();

  ///home global variables // global mean which hold values that we are getting from backend/server
  GlobalPaginationModel findYourBallotPagination = GlobalPaginationModel();
  List<FindYourBallot>? findYourBallotListing;

  @override
  Future<void> onInit() async {
    super.onInit();
    tabController = TabController(length: 5, vsync: this);
    addListenerToFindYourBallotListing();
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

  updatePoliticianAboutSeeMore(bool value) {
    isSeeMore.value = value;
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
  updateUserLocaleModel(UserLocalModel userModel) {
    userLocaleModel.value = userModel;
    update();
  }

  addedSelectedImagesToPostModel(List<XFile> files) {
    createPostModel.value.postMedia ??= [];
    createPostModel.value.postMedia!.addAll(files);
    update();
  }

  // @override
  // void dispose() {
  //   pageController.dispose();
  //   postInfoTabController.dispose();
  //   super.dispose();
  // }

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

  updateEndorseSelectedIndex(int index) {
    selectedEndorseIndex.value = index;
    update();
  }

  reorderItem(int oldIndex, int newIndex) {
    if (oldIndex < newIndex) {
      newIndex -= 1;
      update();
    }

    final String item = accordionHeading.removeAt(oldIndex);
    accordionHeading.insert(newIndex, item);
    update();
  }

  ///function to add listener to find your ballot listing scroll
  ///
  addListenerToFindYourBallotListing() {
    findYourBallotListingController.addListener(() {
      if (findYourBallotListingController.position.maxScrollExtent ==
          findYourBallotListingController.position.pixels) {
        if ((findYourBallotPagination.currentPage ?? 0) <
            (findYourBallotPagination.lastPage ?? 0)) {
          if (findYourBallotAddress.value.isNotEmpty &&
              (findYourBallotYear?.isNotEmpty ?? false)) {
            getFindYourBallotRequest(
                findYourBallotAddress.value, findYourBallotYear!,
                updatePage: true);
          }
        }
      }
    });
  }

  /*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//----------------------------HOME REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  ///get parties listing added by me
  ///
  getFindYourBallotRequest(String address, String year,
      {bool? updatePage = false}) async {
    if (updatePage == false) {
      Util.showLoading(AppTexts.searchingForCandidates);
    }
    try {
      if (updatePage == true) {
        findYourBallotPagination.currentPage =
            findYourBallotPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel =
          await HomeRepository().findYourBallotGetRepo(address, year);
      if (generalResponseModel?.status?.success == true) {
        if (findYourBallotPagination.currentPage == 1) {
          findYourBallotListing = List<FindYourBallot>.from(generalResponseModel
              ?.data
              .map((e) => FindYourBallot.fromJson(e))).toList();
          if (findYourBallotListing?.isNotEmpty ?? false) {
            Get.toNamed(routeHomeBallotResult);
          } else {
            Util.dismiss();
            Util.showErrorSnackBar(AppTexts.noCandidatesFound);
          }
        } else {
          findYourBallotListing ??= [];
          findYourBallotListing!.addAll(List<FindYourBallot>.from(
              generalResponseModel?.data
                  .map((e) => FindYourBallot.fromJson(e))).toList());
          if (findYourBallotListing?.isNotEmpty ?? false) {
            Get.toNamed(routeHomeBallotResult);
          } else {
            Util.dismiss();
            Util.showErrorSnackBar(AppTexts.noCandidatesFound);
          }
        }
        findYourBallotPagination = generalResponseModel!.globalPaginationModel!;
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      Util.dismiss();
      log("Exception in find your ballot request => ${e.toString()}");
    }
    Util.dismiss();
    findYourBallotListing ??= [];
    update();
  }
}
