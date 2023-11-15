class LocalProductSearchModel {
  String? productName;
  int? categoryId;
  int? subCategoryId;
  String? subCategoryName;
  String? categoryName;
  String? minPrice;
  String? maxPrice;

  LocalProductSearchModel(
      {this.categoryId,
      this.productName,
      this.subCategoryId,
      this.subCategoryName,
      this.categoryName,
      this.minPrice,
      this.maxPrice});
}
