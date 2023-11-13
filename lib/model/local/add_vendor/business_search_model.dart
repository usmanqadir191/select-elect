class BusinessSearchModel {
  int? cityId;
  int? stateId;
  String? cityName;
  String? stateName;
  String? searchKeyWord;
  int? isUnionShop;
  BusinessSearchModel(
      {this.cityId,
      this.stateId,
      this.cityName,
      this.stateName,
      this.isUnionShop,
      this.searchKeyWord});
}
