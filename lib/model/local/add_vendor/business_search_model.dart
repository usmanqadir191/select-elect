class BusinessSearchModel {
  int? cityId;
  int? stateId;
  int? temCityId;
  int? temStateId;
  String? cityName;
  String? stateName;
  String? temCityName;
  String? temStateName;
  String? searchKeyWord;
  int? isUnionShop;
  BusinessSearchModel(
      {this.cityId,
      this.stateId,
      this.temCityId,
      this.temStateId,
      this.temCityName,
      this.temStateName,
      this.cityName,
      this.stateName,
      this.isUnionShop,
      this.searchKeyWord});
}
