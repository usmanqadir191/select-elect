import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/configs/routes.dart';
import 'package:select_elect/controller/vendor_controller.dart';
import 'package:select_elect/helpers/app_text.dart';
import 'package:select_elect/model/global/general_response_model.dart';
import 'package:select_elect/model/local/add_vendor/local_order/local_cart.dart';
import 'package:select_elect/model/local/add_vendor/local_order/local_create_order_model.dart';
import 'package:select_elect/repositories/vendor_repository.dart';
import 'package:select_elect/utils/util.dart';

class CartController extends GetxController implements GetxService {
  Rx<LocalCreateOrderModel> localCreateOrder = LocalCreateOrderModel().obs;
  List<MyCartModel> myCartList = [];

  /// Add Product to Cart
  void addToCart(CartProduct product, int quantity, double totalPrice) {
    myCartList.add(MyCartModel(product, quantity, totalPrice));
    update();
  }

  void productIncrement(String id) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        element.quantity += 1;
        element.totalPrice = double.parse(element.product.price) * element.quantity;
      }
    }
    update();
  }

  productDecrement(String id, bool fromCart) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        if (element.quantity > 1) {
          element.quantity -= 1;
          element.totalPrice = double.parse(element.product.price) * element.quantity;
        } else {
          if (fromCart == false) {
            myCartList.removeWhere((element) => element.product.id == id);
            element.totalPrice = 0.0;
            update();
            return '';
          }
        }
      }
    }
    update();
  }

  String? calculateProductPricePerQuantity(
    String id,
  ) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        return "${double.parse(element.product.price) * element.quantity}";
      }
    }
    return "";
  }

  /// check if product exit, show increment button or Add to cart button
  bool checkIfProductExistInCart(String id) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        return true;
      }
    }
    return false;
  }

  /// Give product quantity in cart
  String giveProductQuantityFromCart(String id) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        return element.quantity.toString();
      }
    }
    return "1";
  }

  String? giveTotalPriceSingleProduct(String id) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        return element.totalPrice.toString();
      }
    }
    return "0.0";
  }

  /// Total Price Calculate
  double? calculateTotalPrice() {
    double totalPrice = 0.0;
    for (var item in myCartList) {
      totalPrice += item.totalPrice;
    }
    return totalPrice;
  }

  ///delete Product from Cart
  deleteProductFromCart(int index) {
    if (myCartList.isNotEmpty) {
      myCartList.removeAt(index);
      update();
    }
  }

  ///clear Cart all
  clearCart() {
    if (myCartList.isNotEmpty) {
      myCartList.clear();
      update();
    }
  }

  /// cart- Continue Button - Assign Value to local Order Model
  assignValuesToLocalOrderModel() {
    if (myCartList.isNotEmpty) {
      localCreateOrder.value.orderItem ??= [];
      for (var element in myCartList) {
        localCreateOrder.value.orderItem?.add({
          "price": int.parse(element.product.price),
          "product_id": int.parse(element.product.id),
          "quantity": element.quantity,
        });
      }

      localCreateOrder.value.totalItems = myCartList.length.toString();
      localCreateOrder.value.amount = calculateTotalPrice()?.round().toString();
      update();

      log("--> ${localCreateOrder.value.amount}");
      log("--> ${localCreateOrder.value.orderItem}");
    }
  }

/*

\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//
//---------------------------- CART REPO/API FUNCTIONS---------------------------\\
\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//\\//

*/

  /// create Order Api
  Future<GeneralResponseModel?> createNewOrderApi() async {
    Util.showLoading(AppTexts.pleaseWait);
    GeneralResponseModel? generalResponseModel = await VendorRepository().createOrderRepo(
        localCreateOrder.value,
        Get.find<VendorController>().vendorOrBusinessDetail?.page?.user?.id.toString() ?? "");
    if (generalResponseModel?.status?.success == true) {
      // Util.showToast(generalResponseModel!.status!.message!);
      myCartList.clear();
      localCreateOrder.value = LocalCreateOrderModel();
      Util.dismiss();
      Get.toNamed(routeSendInquirySuccess);
      update();
    } else if (generalResponseModel?.status?.success == false &&
        generalResponseModel?.status?.message != null) {
      Util.dismiss();
      Util.showToast(generalResponseModel!.status!.message!);
    } else {
      Util.dismiss();
      Util.showToast(AppTexts.errorTryAGainLater);
    }
    return null;
  }
}
