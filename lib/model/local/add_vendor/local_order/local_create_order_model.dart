class LocalCreateOrderModel {
  String? note;
  String? amount;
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
  int? price;

  OrderItems({this.productId, this.quantity, this.price});
}
