class LocalProductSearchModel {
  String? productName;
  int? categoryId;
  int? subCategoryId;
  String? subCategoryName;
  String? categoryName;
  String? temCategoryName;
  String? temSubCategoryName;
  int? temCategoryId;
  int? temSubCategoryId;
  String? temMaxPrice;
  String? temMinPrice;
  String? minPrice;
  String? maxPrice;

  LocalProductSearchModel(
      {this.categoryId,
      this.productName,
      this.subCategoryId,
      this.subCategoryName,
      this.categoryName,
      this.temCategoryName,
      this.temSubCategoryName,
      this.temCategoryId,
      this.temSubCategoryId,
      this.temMaxPrice,
      this.temMinPrice,
      this.minPrice,
      this.maxPrice});
}
