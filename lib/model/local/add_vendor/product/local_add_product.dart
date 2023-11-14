import 'package:select_elect/model/local/local_post_media.dart';

class LocalAddProduct {
  String? productName;
  String? categoryId;
  String? categoryName;
  String? subCategoryId;
  String? subCategoryName;
  String? price;
  String? description;
  String? isTopProduct;
  List<LocalPostMediaModel>? productMedia;

  LocalAddProduct(
      {this.productName,
      this.categoryName,
      this.categoryId,
      this.subCategoryId,
      this.subCategoryName,
      this.price,
      this.description,
      this.isTopProduct,
      this.productMedia});
}
