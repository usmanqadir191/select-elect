import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';

class ProfileViewController extends GetxController
    with GetSingleTickerProviderStateMixin {
  RxBool isPublicView = false.obs;
  RxBool isProfileLocked = false.obs;

  late TabController timelineInfoTabController;
  ScrollController? scrollController = ScrollController();
  RxBool isSeeMoreAbout = false.obs;
  RxBool isProfileScroll = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
    timelineInfoTabController = TabController(length: 4, vsync: this);
    listenToUserProfileScrollingState();
  }

  ///function to add listener to listen the
  ///profile scrolling state
  listenToUserProfileScrollingState() {
    scrollController = ScrollController();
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

  ///function to change the user about state
  ///expand to collapse or collapse to expand
  updateUserAboutSeeMore() {
    isSeeMoreAbout.value = !isSeeMoreAbout.value;
    update();
  }

  ///function to update timeline info selected tab index
  updateTimelineInfoTab(int index) {
    timelineInfoTabController.index = index;
    update();
  }

  ///change profile view type
  toggleProfileViewType(bool value) {
    isPublicView.value = value;
    update();
  }
}
