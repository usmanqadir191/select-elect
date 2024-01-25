import 'package:select_elect/model/global/global_product_model.dart';
import 'package:select_elect/model/global/user_global.dart';

class GlobalOrderModel {
  int? id;
  int? userId;
  String? totalAmount;
  int? totalTax;
  int? totalItems;
  UserGlobal? user;
  UserGlobal? customer;
  Inquiry? inquiry;
  List<OrderItems>? orderItems;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;

  GlobalOrderModel(
      {this.id,
      this.userId,
      this.totalAmount,
      this.totalTax,
      this.totalItems,
      this.user,
      this.inquiry,
      this.orderItems,
      this.createdBy,
      this.updatedBy});

  GlobalOrderModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    totalAmount = json['total_amount'];
    totalTax = json['total_tax'];
    totalItems = json['total_items'];
    user = json['user'] != null ? UserGlobal.fromJson(json['user']) : null;
    customer = json['customer'] != null ? UserGlobal.fromJson(json['customer']) : null;

    inquiry = json['inquiry'] != null ? Inquiry.fromJson(json['inquiry']) : null;
    if (json['orderItems'] != null) {
      orderItems = <OrderItems>[];
      json['orderItems'].forEach((v) {
        orderItems!.add(OrderItems.fromJson(v));
      });
    }
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['total_amount'] = totalAmount;
    data['total_tax'] = totalTax;
    data['total_items'] = totalItems;
    data['user'] = user;
    if (inquiry != null) {
      data['inquiry'] = inquiry!.toJson();
    }
    if (orderItems != null) {
      data['orderItems'] = orderItems!.map((v) => v.toJson()).toList();
    }
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    return data;
  }
}

class Inquiry {
  int? id;
  int? orderId;
  String? note;
  String? email;
  String? phoneNumber;
  int? createdBy;
  int? updatedBy;

  Inquiry(
      {this.id,
      this.orderId,
      this.note,
      this.email,
      this.phoneNumber,
      this.createdBy,
      this.updatedBy});

  Inquiry.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderId = json['order_id'];
    note = json['note'];
    email = json['email'];
    phoneNumber = json['phone_number'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['order_id'] = orderId;
    data['note'] = note;
    data['email'] = email;
    data['phone_number'] = phoneNumber;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    return data;
  }
}

class OrderItems {
  int? id;
  int? orderId;
  int? productId;
  GlobalProductModel? product;
  int? quantity;
  int? price;
  int? totalAmount;
  int? tax;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  OrderItems(
      {this.id,
      this.orderId,
      this.productId,
      this.product,
      this.quantity,
      this.price,
      this.totalAmount,
      this.tax,
      this.createdBy,
      this.updatedBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  OrderItems.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    orderId = json['order_id'];
    productId = json['product_id'];
    product = json['product'] != null ? GlobalProductModel.fromJson(json['product']) : null;
    quantity = json['quantity'];
    price = json['price'];
    totalAmount = json['total_amount'];
    tax = json['tax'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['order_id'] = orderId;
    data['product_id'] = productId;
    if (product != null) {
      data['product'] = product!.toJson();
    }
    data['quantity'] = quantity;
    data['price'] = price;
    data['total_amount'] = totalAmount;
    data['tax'] = tax;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
