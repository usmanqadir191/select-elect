import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:select_elect/controller/user_controller.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/api.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/global/global_order_model.dart';
import 'package:select_elect/model/global/global_pagination_model.dart';
import 'package:select_elect/repositories/vendor_repository.dart';
import 'package:select_elect/utils/util.dart';

class OrderController extends GetxController {
  OrderController({required this.isPrivate});
  GlobalPaginationModel myOrderPagination = GlobalPaginationModel();
  ScrollController? myOrderScrollController = ScrollController();
  List<GlobalOrderModel>? globalOrderList;
  GlobalOrderModel? orderDetail;
  RxBool isPrivate = false.obs;

  @override
  void onInit() {
    if (isPrivate.isTrue) {
      getOrderListingBusiness(
          userId: Get.find<VendorController>().vendorOrBusinessDetail?.page?.user?.id.toString());
      addListenerToMyOrderScrolling(
          Get.find<VendorController>().vendorOrBusinessDetail?.page?.user?.id.toString() ?? "");
    } else {
      getOrderListing(userId: Get.find<UserController>().userModel.value.id.toString());
      addListenerToMyOrderScrolling(Get.find<UserController>().userModel.value.id.toString());
    }

    super.onInit();
  }

  addListenerToMyOrderScrolling(String userId) {
    myOrderScrollController!.addListener(() {
      if (myOrderScrollController!.position.maxScrollExtent ==
          myOrderScrollController!.position.pixels) {
        if (myOrderPagination.currentPage! < myOrderPagination.lastPage!) {
          if (isPrivate.isTrue) {
            getOrderListingBusiness(updatePage: true, userId: userId);
          } else {
            getOrderListing(updatePage: true, userId: userId);
          }
        }
      }
    });
  }

/*

  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//---------------------------- ORDER REPO/API FUNCTIONS---------------------------\\
  \\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

  */

  /// Get order listing-user
  getOrderListing({
    bool updatePage = false,
    String? userId,
  }) async {
    try {
      if (updatePage == true) {
        myOrderPagination.currentPage = myOrderPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel = await VendorRepository().getOrderListingRepo(
          queryParams: ApiHelper.getOrderListingQueryParam(
        userId: userId,
        perPage: 5,
        page: myOrderPagination.currentPage,
        sortField: "created_at",
        sortOrder: "Desc",
      ));
      if (generalResponseModel?.status?.success == true) {
        if (myOrderPagination.currentPage == 1) {
          globalOrderList = List<GlobalOrderModel>.from(
              generalResponseModel?.data.map((e) => GlobalOrderModel.fromJson(e))).toList();
          update();
        } else {
          globalOrderList ??= [];
          globalOrderList?.addAll(List<GlobalOrderModel>.from(
              generalResponseModel?.data.map((e) => GlobalOrderModel.fromJson(e))).toList());
          update();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          myOrderPagination = generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get order list => ${e.toString()}");
    }
    globalOrderList ??= [];
    update();
  }

  getOrderListingBusiness({
    bool updatePage = false,
    String? userId,
  }) async {
    try {
      if (updatePage == true) {
        myOrderPagination.currentPage = myOrderPagination.currentPage! + 1;
      }
      GeneralResponseModel? generalResponseModel =
          await VendorRepository().getOrderListingBusinessRepo(
              queryParams: ApiHelper.getOrderListingQueryParam(
        userId: userId,
        perPage: 5,
        page: myOrderPagination.currentPage,
        sortField: "created_at",
        sortOrder: "Desc",
      ));
      if (generalResponseModel?.status?.success == true) {
        if (myOrderPagination.currentPage == 1) {
          globalOrderList = List<GlobalOrderModel>.from(
              generalResponseModel?.data.map((e) => GlobalOrderModel.fromJson(e))).toList();
          update();
        } else {
          globalOrderList ??= [];
          globalOrderList?.addAll(List<GlobalOrderModel>.from(
              generalResponseModel?.data.map((e) => GlobalOrderModel.fromJson(e))).toList());
          update();
        }
        if (generalResponseModel?.globalPaginationModel != null) {
          myOrderPagination = generalResponseModel!.globalPaginationModel!;
        }
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        Util.showToast(generalResponseModel!.status!.message!);
      } else {
        Util.showToast(AppTexts.errorTryAGainLater);
      }
    } catch (e) {
      log("exception in get order list => ${e.toString()}");
    }
    globalOrderList ??= [];
    update();
  }

  ///Get Order detail
  getOrderDetailRequest(int id) async {
    try {
      orderDetail = null;
      GeneralResponseModel? generalResponseModel = await VendorRepository().getOrderDetailRepo(id);
      if (generalResponseModel?.status?.success == true) {
        orderDetail = GlobalOrderModel.fromJson(generalResponseModel?.data ?? {});
        update();
      } else if (generalResponseModel?.status?.success == false &&
          generalResponseModel?.status?.message != null) {
        orderDetail = GlobalOrderModel();
        Util.showToast(generalResponseModel?.status?.message ?? "Here is an error");
      } else {
        orderDetail = GlobalOrderModel();
        Util.showToast(AppTexts.errorTryAGainLater);
        update();
      }
    } catch (e) {
      log("exception in order detail request => ${e.toString()}");
      orderDetail = GlobalOrderModel();
      update();
    }
    update();
  }
}
