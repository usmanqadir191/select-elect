import 'package:select_elect/model/global/global_city_model.dart';
import 'package:select_elect/model/global/global_state_model.dart';

class VendorDetailModel {
  String? vendorName, about;
  int? isUnionShop = 0;
  int? cityId;
  int? stateId;
  GlobalCityModel? city;
  GlobalStateModel? state;
  List<String>? servicesTag;

  VendorDetailModel({
    this.vendorName,
    this.about,
    this.isUnionShop = 0,
    this.cityId,
    this.city,
    this.state,
    this.stateId,
    this.servicesTag,
  });
}
