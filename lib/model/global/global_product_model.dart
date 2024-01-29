import 'package:select_elect/model/global/global_category_model.dart';
import 'package:select_elect/model/global/timeline_models/post_media.dart';

class GlobalProductModel {
  int? id;
  int? userId;
  String? productTitle;
  String? slug;
  int? isTopProduct;
  dynamic price;
  dynamic salePrice;
  int? status;
  List<Medias>? medias;
  List<GlobalCategoryModel>? subCategory;
  String? description;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;

  GlobalProductModel(
      {this.id,
      this.userId,
      this.productTitle,
      this.slug,
      this.isTopProduct,
      this.price,
      this.salePrice,
      this.status,
      this.description,
      this.createdBy,
      this.updatedBy,
      this.createdAt,
      this.updatedAt});

  GlobalProductModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    userId = json['user_id'];
    productTitle = json['product_title'];
    slug = json['slug'];
    isTopProduct = json['is_top_product'] != null && json['is_top_product'].runtimeType == String
        ? int.parse(json['is_top_product'])
        : json['is_top_product'] ?? 0;

    price = json['price'] != null && json['price'].runtimeType == String
        ? double.parse(json['price'])
        : json['price'];

    salePrice = json['sale_price'];
    status = json['status'] ?? 1;
    if (json['medias'] != null) {
      medias = <Medias>[];
      json['medias'].forEach((v) {
        medias?.add(Medias.fromJson(v));
      });
    } else {
      medias = [];
    }
    if (json['sub_categories'] != null) {
      subCategory = <GlobalCategoryModel>[];
      json['sub_categories'].forEach((v) {
        subCategory!.add(GlobalCategoryModel.fromJson(v));
      });
    }
    description = json['description'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['user_id'] = userId;
    data['product_title'] = productTitle;
    data['slug'] = slug;
    data['is_top_product'] = isTopProduct;
    data['price'] = price;
    data['sale_price'] = salePrice;
    data['status'] = status;
    if (medias != null) {
      data['medias'] = medias!.map((v) => v.toJson()).toList();
    }
    if (subCategory != null) {
      data['sub_categories'] = subCategory!.map((v) => v.toJson()).toList();
    }
    data['description'] = description;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}
