import 'package:flutter/material.dart';
import 'package:get/get.dart';

class DiscoverSearchController extends GetxController {
  TextEditingController searchController = TextEditingController();
  bool showSearchSuggestions = false;
  Rx<FocusNode> focusNodes = FocusNode().obs;

  updateShowSearchSuggestion(bool value) {
    showSearchSuggestions = value;
    update();
  }
}
