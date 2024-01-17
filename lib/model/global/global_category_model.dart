class GlobalCategoryModel {
  int? id;
  int? parentCategoryId;
  String? title;
  String? categoryImage;
  GlobalCategoryModel? parentCategory;
  List<GlobalCategoryModel>? subCategories;
  int? createdBy;
  int? updatedBy;
  String? createdAt;
  String? updatedAt;
  String? deletedAt;

  GlobalCategoryModel(
      {this.id,
      this.parentCategoryId,
      this.title,
      this.categoryImage,
      this.parentCategory,
      this.subCategories,
      this.createdBy,
      this.updatedBy,
      this.createdAt,
      this.updatedAt,
      this.deletedAt});

  GlobalCategoryModel.fromJson(Map<String, dynamic> json) {
    id = json['id'];
    parentCategoryId = json['parent_category_id'];
    title = json['title'];
    categoryImage = json['category_image'];
    parentCategory = json['parent_category'] != null
        ? GlobalCategoryModel.fromJson(json['parent_category'])
        : null;
    if (json['sub_categories'] != null) {
      subCategories = <GlobalCategoryModel>[];
      json['sub_categories'].forEach((v) {
        subCategories!.add(GlobalCategoryModel.fromJson(v));
      });
    } else {
      subCategories = [];
    }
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
    data['parent_category'] = parentCategory?.toJson();
    data['sub_categories'] = subCategories?.map((v) => v.toJson()).toList() ?? [];
    data['created_by'] = createdBy;
    data['updated_by'] = updatedBy;
    data['created_at'] = createdAt;
    data['updated_at'] = updatedAt;
    data['deleted_at'] = deletedAt;
    return data;
  }
}
