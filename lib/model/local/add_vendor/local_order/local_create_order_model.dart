class LocalCreateOrderModel {
  String? note;
  double? amount;
  String? totalItems;
  List<Map>? orderItem;
  String? phoneNumber;
  String? email;

  LocalCreateOrderModel(
      {this.note,
      this.amount,
      this.totalItems,
      this.orderItem,
      this.phoneNumber = "",
      this.email = ""});
}

class OrderItems {
  int? productId;
  int? quantity;
  double? price;

  OrderItems({this.productId, this.quantity, this.price});
}
