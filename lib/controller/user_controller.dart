import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';

class UserController extends GetxController {
  ScrollController? scrollController = ScrollController();
  RxBool isSeeMoreAbout = false.obs;
  RxBool isProfileScroll = false.obs;

  @override
  Future<void> onInit() async {
    super.onInit();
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

  updateUserAboutSeeMore() {
    isSeeMoreAbout.value = !isSeeMoreAbout.value;
    update();
  }
}
