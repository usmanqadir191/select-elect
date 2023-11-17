class LocalCreateOrderModel {
  String? note;
  String? amount;
  String? totalItems;
  List<Map>? orderItem;

  LocalCreateOrderModel({this.note, this.amount, this.totalItems, this.orderItem});
}

class OrderItems {
  int? productId;
  int? quantity;
  int? price;

  OrderItems({this.productId, this.quantity, this.price});
}
