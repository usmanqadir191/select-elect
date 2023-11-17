import 'package:select_elect/model/global/global_product_model.dart';

class CartProduct {
  final String id;
  final GlobalProductModel productModel;
  String price;
  CartProduct(
    this.id,
    this.productModel,
    this.price,
  );
}

class MyCartModel {
  final CartProduct product;
  int quantity;
  double totalPrice = 0.0;

  MyCartModel(this.product, this.quantity, this.totalPrice);
}
