import 'package:get/get.dart';
import 'package:select_elect/model/local/add_vendor/local_order/local_cart.dart';
import 'package:select_elect/model/local/add_vendor/local_order/local_create_order_model.dart';

class CartController extends GetxController implements GetxService {
  Rx<LocalCreateOrderModel> localCreateOrder = LocalCreateOrderModel().obs;
  List<MyCartModel> myCartList = [];

  /// Add Product to Cart
  void addToCart(
    CartProduct product,
    int quantity,
  ) {
    myCartList.add(MyCartModel(product, quantity));
    update();
  }

  void productIncrement(String id) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        element.quantity += 1;
      }
    }
    update();
  }

  productDecrement(String id) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        if (element.quantity > 1) {
          element.quantity -= 1;
        } else {
          myCartList.removeWhere((element) => element.product.id == id);
          update();
          return '';
        }
      }
    }
    update();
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

  String giveProductQuantityFromCart(String id) {
    for (var element in myCartList) {
      if (element.product.id == id) {
        return element.quantity.toString();
      }
    }
    return "1";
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
