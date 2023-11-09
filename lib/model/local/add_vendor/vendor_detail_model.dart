class VendorDetailModel {
  String? vendorName, about;
  int? isUnionShop = 0;
  int? cityId;
  int? stateId;
  List<String>? servicesTag;

  VendorDetailModel({
    this.vendorName,
    this.about,
    this.isUnionShop = 0,
    this.cityId,
    this.stateId,
    this.servicesTag,
  });
}
