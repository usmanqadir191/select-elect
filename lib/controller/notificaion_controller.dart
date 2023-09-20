import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/model/global/global_vendor_model.dart';
import 'package:select_elect/repositories/vendor_repository.dart';
import 'package:select_elect/utils/util.dart';

class NotificationController extends GetxController {
  RxString selectedNotificationFilter = "".obs;
  RxString selectedSortFilter = "".obs;

  ///global parameters or objects to hold data that
  ///we are getting from server
  ///
  GlobalPaginationModel notificationsPagination = GlobalPaginationModel();
  List<GlobalVendorModel>? notifications;

  updateSelectSortFilter(String value) {
    selectedSortFilter.value = value;
    update();
  }

  updateSelectedNotificationFilter(String value) {
    selectedNotificationFilter.value = value;
    update();
  }

  clearAllFilter() {
    selectedNotificationFilter.value = "";
    selectedSortFilter.value = "";
    update();
  }

  ///api functions to interact with server
  ///
  ///

  ///get notifications listing api function
  ///
  getVendorsListingRequest({bool updatePage = false}) async {
    try {
      if (updatePage == true) {
        notificationsPagination.currentPage =
            notificationsPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel = await VendorRepository()
          .getMyVendorsRepo(
              queryParams: ApiHelper.getQueryParamsWithCustomPage(
                  notificationsPagination.currentPage!));
      if (generalResponseModel?.status?.success == true) {
        if (notificationsPagination.currentPage != 1) {
          notifications?.addAll(List<GlobalVendorModel>.from(
              generalResponseModel?.data
                  .map((e) => GlobalVendorModel.fromJson(e))).toList());
        } else {
          notifications = List<GlobalVendorModel>.from(generalResponseModel
              ?.data
              .map((e) => GlobalVendorModel.fromJson(e))).toList();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          notificationsPagination =
              generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get notifications listing => ${e.toString()}");
    }
    notifications ??= [];
    update();
  }
}
