import 'dart:developer';

import 'package:select_elect/model/global/timeline_models/post_media.dart';

class GlobalProductModel {
  int? id;
  int? userId;
  String? productTitle;
  String? slug;
  int? isTopProduct;
  int? price;
  String? salePrice;
  int? status;
  List<Medias>? medias;
  List<Categories>? categories;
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
    isTopProduct =
        json['is_top_product'] != null && json['is_top_product'].runtimeType == String
            ? int.parse(json['is_top_product'])
            : json['is_top_product'];

    price = json['price'] != null && json['price'].runtimeType == String
        ? int.parse(json['price'])
        : json['price'];

    salePrice = json['sale_price'];
    status = json['status'];
    if (json['medias'] != null) {
      medias = <Medias>[];
      json['medias'].forEach((v) {
        medias?.add(Medias.fromJson(v));
      });
    }
    if (json['categories'] != null) {
      categories = <Categories>[];
      json['categories'].forEach((v) {
        categories!.add(Categories.fromJson(v));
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
    if (categories != null) {
      data['categories'] = categories!.map((v) => v.toJson()).toList();
    }
    data['description'] = description;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    return data;
  }
}

class Categories {
  int? id;
  int? parentCategoryId;
  String? title;
  String? categoryImage;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  Categories(
      {this.id,
      this.parentCategoryId,
      this.title,
      this.categoryImage,
      this.createdBy,
      this.updatedBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  Categories.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    parentCategoryId = json['parent_category_id'];
    title = json['title'];
    categoryImage = json['category_image'];
    createdBy = json['created_by'];
    updatedBy = json['updated_by'];
    createdAt = json['created_at'];
    updatedAt = json['updated_at'];
    deletedAt = json['deleted_at'];
  }

  Map<String, dynamic> toJson() {
    final Map<String, dynamic> data = <String, dynamic>{};
    data['id'] = id;
    data['parent_category_id'] = parentCategoryId;
    data['title'] = title;
    data['category_image'] = categoryImage;
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
