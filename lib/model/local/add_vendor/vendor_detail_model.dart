class VendorDetailModel {
  String? vendorName, address, about;
  int? isUnionShop = 0;

  VendorDetailModel({
    this.vendorName,
    this.about,
    this.address,
    this.isUnionShop = 0,
  });
}
