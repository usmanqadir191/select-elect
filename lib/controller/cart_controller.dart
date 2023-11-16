import 'dart:developer';

import 'package:get/get.dart';
import 'package:select_elect/model/local/add_vendor/local_order/local_cart.dart';
import 'package:select_elect/model/local/add_vendor/local_order/local_create_order_model.dart';

class CartController extends GetxController implements GetxService {
  Rx<LocalCreateOrderModel> localCreateOrder = LocalCreateOrderModel().obs;
  List<MyCartModel> myCartList = [];

  /// Add Product to Cart
  void addToCart(CartProduct product, int quantity, String value) {
    if (myCartList.isNotEmpty) {
      myCartList.every(
        (item) {
          if (item.product.id == product.id) {
            if (value == "+1") {
              item.quantity += 1;
            } else {
              if (item.quantity > 1) {
                item.quantity -= 1;
              } else {
                myCartList.remove(item);
                log("no negative or zero value");
                update();
              }
            }

            return true;
          } else {
            myCartList.add(MyCartModel(product, quantity));
            log(myCartList.length.toString());
            return false;
          }
        },
      );
    } else {
      myCartList.add(MyCartModel(product, quantity));
    }

    update();
  }

  /// check if product exit, show increment button or Add to cart button
  bool checkIfProductExistInCart(String id) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        return true;
      } else {
        return false;
      }
    }
    return false;
  }

  String giveProductQuantityFromCart(String id) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        return element.quantity.toString();
      } else {
        return "";
      }
    }
    return "";
  }

  /// Total Price Calculate
  double calculateTotalPrice() {
    double totalPrice = 0.0;
    for (var item in myCartList) {
      totalPrice += int.parse(item.product.price) * item.quantity;
    }
    return totalPrice;
  }
}
