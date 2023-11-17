import 'package:select_elect/model/global/timeline_models/post_media.dart';
import 'package:select_elect/model/local/local_post_media.dart';

class LocalAddProduct {
  int? id;
  String? productName;
  String? categoryId;
  String? categoryName;
  String? subCategoryId;
  String? subCategoryName;
  String? price;
  String? description;
  String? isTopProduct;
  List<LocalPostMediaModel>? productMedia;
  List<Medias>? previousMedia;
  List<int>? deletedMedia;

  LocalAddProduct(
      {this.id,
      this.productName,
      this.categoryName,
      this.categoryId,
      this.subCategoryId,
      this.subCategoryName,
      this.price,
      this.description,
      this.isTopProduct,
      this.productMedia,
      this.previousMedia,
      this.deletedMedia});
}
